import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/debt.dart';
import '../entities/debt_draft.dart';
import '../repositories/debt_repository.dart';
import '../services/debt_opening_link_rules.dart';

/// "Vincular un movimiento ya registrado": creates a debt whose opening record
/// (registro inicial) is a `Transaction` the user had already recorded, instead
/// of inserting a new movement.
///
/// Unlike `CreateDebtWithOpeningMovement`, nothing moves an account here: the
/// money was already registered, so the debt is stored with
/// `principalMinor == 0` and `initialTransactionId == transactionId`, and the
/// movement gains only its `debtId`. The derived balance therefore counts the
/// movement's amount once.
///
/// Flow: validate the draft (and reject one that carries an `id`, this only
/// creates), read the movement through the repository, apply
/// [DebtOpeningLinkRules], then delegate the atomic write. The write re-checks
/// the same rules inside its transaction to survive a concurrent link.
///
/// The draft's typed `principalMinor` passes `DebtDraft.validated` like any
/// other draft but is never persisted nor compared with the movement's amount
/// (decision D1 of `link-existing-movement-to-new-debt`): the movement's own
/// amount is the debt's opening figure.
@injectable
class CreateDebtWithLinkedMovement {
  const CreateDebtWithLinkedMovement(this._repository);

  final DebtRepository _repository;

  FutureResult<Debt> call({
    required DebtDraft draft,
    required String transactionId,
  }) {
    final prepared = draft.validated().fold<Result<DebtDraft>>(
          Left.new,
          (validated) => validated.id == null
              ? Right(validated)
              : const Left(
                  ValidationFailure(
                    'a new debt cannot carry an id',
                    field: DebtDraft.fieldId,
                  ),
                ),
        );

    return prepared.fold<FutureResult<Debt>>(
      (failure) async => Left(failure),
      (validated) async {
        if (transactionId.trim().isEmpty) {
          return const Left(
            ValidationFailure(
              'a transaction id is required',
              field: DebtOpeningLinkRules.fieldTransactionId,
            ),
          );
        }

        final candidateResult =
            await _repository.getOpeningMovementCandidate(transactionId);
        return candidateResult.fold<FutureResult<Debt>>(
          (failure) async => Left(failure),
          (candidate) => DebtOpeningLinkRules.validate(
            draft: validated,
            candidate: candidate,
          ).fold<FutureResult<Debt>>(
            (failure) async => Left(failure),
            (_) => _repository.createDebtWithLinkedMovement(
              draft: validated,
              transactionId: transactionId,
            ),
          ),
        );
      },
    );
  }
}
