// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:billetudo/core/bootstrap/first_launch_offline_cubit.dart'
    as _i101;
import 'package:billetudo/core/crash/crash_reporter.dart' as _i474;
import 'package:billetudo/core/database/app_database.dart' as _i249;
import 'package:billetudo/core/di/register_module.dart' as _i77;
import 'package:billetudo/core/legal/data/datasources/legal_documents_cache_datasource.dart'
    as _i1055;
import 'package:billetudo/core/legal/data/datasources/legal_manifest_remote_datasource.dart'
    as _i53;
import 'package:billetudo/core/legal/data/repositories/legal_documents_repository_impl.dart'
    as _i724;
import 'package:billetudo/core/legal/domain/repositories/legal_documents_repository.dart'
    as _i1;
import 'package:billetudo/core/legal/domain/usecases/accept_legal_documents.dart'
    as _i836;
import 'package:billetudo/core/legal/domain/usecases/get_changed_legal_documents.dart'
    as _i1013;
import 'package:billetudo/core/legal/domain/usecases/get_legal_manifest.dart'
    as _i888;
import 'package:billetudo/core/legal/domain/usecases/resolve_legal_document.dart'
    as _i223;
import 'package:billetudo/core/legal/domain/usecases/should_show_reacceptance.dart'
    as _i961;
import 'package:billetudo/core/legal/presentation/cubit/legal_acceptance_cubit.dart'
    as _i168;
import 'package:billetudo/core/legal/presentation/cubit/legal_reacceptance_cubit.dart'
    as _i706;
import 'package:billetudo/core/notes/data/repositories/note_suggestions_repository_impl.dart'
    as _i670;
import 'package:billetudo/core/notes/domain/repositories/note_suggestions_repository.dart'
    as _i509;
import 'package:billetudo/core/notes/domain/usecases/get_note_suggestions.dart'
    as _i1061;
import 'package:billetudo/core/notifications/data/local_notification_scheduler.dart'
    as _i996;
import 'package:billetudo/core/notifications/data/localized_notification_messages.dart'
    as _i872;
import 'package:billetudo/core/notifications/data/shared_preferences_notification_preferences.dart'
    as _i275;
import 'package:billetudo/core/notifications/domain/repositories/notification_messages.dart'
    as _i598;
import 'package:billetudo/core/notifications/domain/repositories/notification_preferences.dart'
    as _i173;
import 'package:billetudo/core/notifications/domain/repositories/notification_scheduler.dart'
    as _i239;
import 'package:billetudo/core/notifications/domain/usecases/ensure_notification_permission.dart'
    as _i175;
import 'package:billetudo/core/notifications/domain/usecases/initialize_notifications.dart'
    as _i105;
import 'package:billetudo/core/notifications/domain/usecases/open_notification_system_settings.dart'
    as _i1052;
import 'package:billetudo/core/notifications/domain/usecases/read_notification_permission.dart'
    as _i442;
import 'package:billetudo/core/notifications/domain/usecases/read_notification_preferences.dart'
    as _i308;
import 'package:billetudo/core/notifications/domain/usecases/set_notification_kind_enabled.dart'
    as _i860;
import 'package:billetudo/core/preferences/account_filter_preference_datasource.dart'
    as _i248;
import 'package:billetudo/core/preferences/debt_payment_toggle_preference_datasource.dart'
    as _i554;
import 'package:billetudo/core/security/secure_clipboard.dart' as _i486;
import 'package:billetudo/core/security/secure_storage_service.dart' as _i1034;
import 'package:billetudo/core/sync/data/datasources/backup_id_collision_datasource.dart'
    as _i200;
import 'package:billetudo/core/sync/data/datasources/data_ownership_claimer.dart'
    as _i967;
import 'package:billetudo/core/sync/data/datasources/json_sync_log_store.dart'
    as _i466;
import 'package:billetudo/core/sync/data/datasources/json_sync_quarantine_store.dart'
    as _i312;
import 'package:billetudo/core/sync/data/datasources/json_sync_retry_ledger_store.dart'
    as _i646;
import 'package:billetudo/core/sync/data/datasources/power_sync_status_source.dart'
    as _i358;
import 'package:billetudo/core/sync/data/datasources/supabase_operation_uploader.dart'
    as _i257;
import 'package:billetudo/core/sync/data/datasources/sync_log_store.dart'
    as _i811;
import 'package:billetudo/core/sync/data/datasources/sync_operation_uploader.dart'
    as _i190;
import 'package:billetudo/core/sync/data/datasources/sync_quarantine_store.dart'
    as _i568;
import 'package:billetudo/core/sync/data/datasources/sync_retry_ledger_store.dart'
    as _i390;
import 'package:billetudo/core/sync/data/datasources/sync_retry_watchdog.dart'
    as _i136;
import 'package:billetudo/core/sync/data/datasources/sync_status_source.dart'
    as _i130;
import 'package:billetudo/core/sync/data/datasources/sync_storage_directory.dart'
    as _i766;
import 'package:billetudo/core/sync/data/repositories/sync_log_repository_impl.dart'
    as _i133;
import 'package:billetudo/core/sync/data/repositories/sync_quarantine_repository_impl.dart'
    as _i850;
import 'package:billetudo/core/sync/data/repositories/sync_status_repository_impl.dart'
    as _i975;
import 'package:billetudo/core/sync/domain/repositories/backup_id_collision_resolver.dart'
    as _i765;
import 'package:billetudo/core/sync/domain/repositories/sync_log_repository.dart'
    as _i666;
import 'package:billetudo/core/sync/domain/repositories/sync_quarantine_repository.dart'
    as _i400;
import 'package:billetudo/core/sync/domain/repositories/sync_status_repository.dart'
    as _i691;
import 'package:billetudo/core/sync/domain/usecases/clear_sync_log.dart'
    as _i623;
import 'package:billetudo/core/sync/domain/usecases/discard_all_quarantined_operations.dart'
    as _i192;
import 'package:billetudo/core/sync/domain/usecases/discard_quarantined_operation.dart'
    as _i427;
import 'package:billetudo/core/sync/domain/usecases/export_sync_log.dart'
    as _i177;
import 'package:billetudo/core/sync/domain/usecases/get_pending_upload_count.dart'
    as _i102;
import 'package:billetudo/core/sync/domain/usecases/get_quarantined_operations.dart'
    as _i783;
import 'package:billetudo/core/sync/domain/usecases/retry_all_quarantined_operations.dart'
    as _i883;
import 'package:billetudo/core/sync/domain/usecases/retry_quarantined_operation.dart'
    as _i215;
import 'package:billetudo/core/sync/domain/usecases/watch_quarantined_operations.dart'
    as _i239;
import 'package:billetudo/core/sync/domain/usecases/watch_sync_log.dart'
    as _i77;
import 'package:billetudo/core/sync/domain/usecases/watch_sync_status.dart'
    as _i567;
import 'package:billetudo/core/sync/domain/usecases/watch_sync_status_details.dart'
    as _i773;
import 'package:billetudo/core/sync/presentation/cubit/sync_log_cubit.dart'
    as _i897;
import 'package:billetudo/core/sync/presentation/cubit/sync_status_cubit.dart'
    as _i696;
import 'package:billetudo/core/theme/theme_mode_cubit.dart' as _i407;
import 'package:billetudo/core/theme/theme_preference_datasource.dart' as _i207;
import 'package:billetudo/core/utils/ai_client_context.dart' as _i1026;
import 'package:billetudo/core/utils/money_formatter.dart' as _i731;
import 'package:billetudo/features/accounts/data/datasources/account_number_local_datasource.dart'
    as _i612;
import 'package:billetudo/features/accounts/data/datasources/accounts_local_datasource.dart'
    as _i533;
import 'package:billetudo/features/accounts/data/repositories/account_repository_impl.dart'
    as _i304;
import 'package:billetudo/features/accounts/domain/repositories/account_repository.dart'
    as _i1067;
import 'package:billetudo/features/accounts/domain/usecases/adjust_account_balance.dart'
    as _i230;
import 'package:billetudo/features/accounts/domain/usecases/archive_account.dart'
    as _i79;
import 'package:billetudo/features/accounts/domain/usecases/create_account.dart'
    as _i703;
import 'package:billetudo/features/accounts/domain/usecases/delete_account.dart'
    as _i574;
import 'package:billetudo/features/accounts/domain/usecases/get_account_deletion_impact.dart'
    as _i807;
import 'package:billetudo/features/accounts/domain/usecases/get_account_number.dart'
    as _i306;
import 'package:billetudo/features/accounts/domain/usecases/has_any_active_account.dart'
    as _i1062;
import 'package:billetudo/features/accounts/domain/usecases/reorder_accounts.dart'
    as _i787;
import 'package:billetudo/features/accounts/domain/usecases/set_card_balance_primary.dart'
    as _i574;
import 'package:billetudo/features/accounts/domain/usecases/unarchive_account.dart'
    as _i536;
import 'package:billetudo/features/accounts/domain/usecases/update_account.dart'
    as _i724;
import 'package:billetudo/features/accounts/domain/usecases/watch_account_detail.dart'
    as _i325;
import 'package:billetudo/features/accounts/domain/usecases/watch_accounts.dart'
    as _i837;
import 'package:billetudo/features/accounts/domain/usecases/watch_accounts_overview.dart'
    as _i902;
import 'package:billetudo/features/accounts/domain/usecases/watch_active_accounts_count.dart'
    as _i739;
import 'package:billetudo/features/accounts/domain/usecases/watch_archived_accounts.dart'
    as _i545;
import 'package:billetudo/features/accounts/presentation/cubit/account_detail_cubit.dart'
    as _i502;
import 'package:billetudo/features/accounts/presentation/cubit/account_form_cubit.dart'
    as _i1070;
import 'package:billetudo/features/accounts/presentation/cubit/accounts_list_cubit.dart'
    as _i531;
import 'package:billetudo/features/accounts/presentation/cubit/adjust_balance_cubit.dart'
    as _i1059;
import 'package:billetudo/features/accounts/presentation/cubit/archived_accounts_cubit.dart'
    as _i958;
import 'package:billetudo/features/ai/data/datasources/ai_history_local_datasource.dart'
    as _i981;
import 'package:billetudo/features/ai/data/datasources/ai_insight_conversation_local_datasource.dart'
    as _i493;
import 'package:billetudo/features/ai/data/datasources/ai_remote_datasource.dart'
    as _i636;
import 'package:billetudo/features/ai/data/datasources/ai_report_remote_datasource.dart'
    as _i827;
import 'package:billetudo/features/ai/data/repositories/ai_history_repository_impl.dart'
    as _i99;
import 'package:billetudo/features/ai/data/repositories/ai_insight_conversation_repository_impl.dart'
    as _i109;
import 'package:billetudo/features/ai/data/repositories/ai_report_repository_impl.dart'
    as _i166;
import 'package:billetudo/features/ai/data/repositories/ai_repository_impl.dart'
    as _i181;
import 'package:billetudo/features/ai/domain/repositories/ai_history_repository.dart'
    as _i179;
import 'package:billetudo/features/ai/domain/repositories/ai_insight_conversation_repository.dart'
    as _i395;
import 'package:billetudo/features/ai/domain/repositories/ai_report_repository.dart'
    as _i826;
import 'package:billetudo/features/ai/domain/repositories/ai_repository.dart'
    as _i526;
import 'package:billetudo/features/ai/domain/usecases/append_ai_message.dart'
    as _i782;
import 'package:billetudo/features/ai/domain/usecases/build_financial_snapshot.dart'
    as _i5;
import 'package:billetudo/features/ai/domain/usecases/check_ai_access.dart'
    as _i699;
import 'package:billetudo/features/ai/domain/usecases/clear_ai_history.dart'
    as _i11;
import 'package:billetudo/features/ai/domain/usecases/clear_all_ai_history.dart'
    as _i562;
import 'package:billetudo/features/ai/domain/usecases/execute_ai_action.dart'
    as _i455;
import 'package:billetudo/features/ai/domain/usecases/get_conversation_for_insight.dart'
    as _i142;
import 'package:billetudo/features/ai/domain/usecases/link_insight_to_conversation.dart'
    as _i146;
import 'package:billetudo/features/ai/domain/usecases/report_ai_message.dart'
    as _i494;
import 'package:billetudo/features/ai/domain/usecases/resolve_ai_tool_call.dart'
    as _i1057;
import 'package:billetudo/features/ai/domain/usecases/resume_or_create_ai_conversation.dart'
    as _i61;
import 'package:billetudo/features/ai/domain/usecases/send_ai_turn.dart'
    as _i598;
import 'package:billetudo/features/ai/domain/usecases/start_new_ai_conversation.dart'
    as _i196;
import 'package:billetudo/features/ai/domain/usecases/update_ai_proposal_status.dart'
    as _i723;
import 'package:billetudo/features/ai/domain/usecases/watch_ai_conversations.dart'
    as _i1039;
import 'package:billetudo/features/ai/domain/usecases/watch_ai_messages.dart'
    as _i817;
import 'package:billetudo/features/ai/presentation/cubit/ai_action_cubit.dart'
    as _i1056;
import 'package:billetudo/features/ai/presentation/cubit/ai_chat_cubit.dart'
    as _i433;
import 'package:billetudo/features/ai/presentation/cubit/ai_consent_cubit.dart'
    as _i587;
import 'package:billetudo/features/ai/presentation/cubit/ai_conversation_read_cubit.dart'
    as _i44;
import 'package:billetudo/features/ai/presentation/cubit/ai_history_cubit.dart'
    as _i369;
import 'package:billetudo/features/ai/presentation/cubit/ai_report_cubit.dart'
    as _i136;
import 'package:billetudo/features/auth/data/datasources/apple_auth_datasource.dart'
    as _i22;
import 'package:billetudo/features/auth/data/datasources/ever_signed_in_datasource.dart'
    as _i464;
import 'package:billetudo/features/auth/data/datasources/google_auth_datasource.dart'
    as _i235;
import 'package:billetudo/features/auth/data/datasources/local_data_conflict_datasource.dart'
    as _i959;
import 'package:billetudo/features/auth/data/datasources/local_data_ownership_datasource.dart'
    as _i718;
import 'package:billetudo/features/auth/data/datasources/local_data_summary_datasource.dart'
    as _i835;
import 'package:billetudo/features/auth/data/datasources/local_data_wipe_datasource.dart'
    as _i173;
import 'package:billetudo/features/auth/data/datasources/powersync_connector.dart'
    as _i872;
import 'package:billetudo/features/auth/data/datasources/seed_category_ownership_remote_datasource.dart'
    as _i226;
import 'package:billetudo/features/auth/data/repositories/auth_repository_impl.dart'
    as _i13;
import 'package:billetudo/features/auth/domain/repositories/auth_repository.dart'
    as _i913;
import 'package:billetudo/features/auth/domain/usecases/cancel_account_conflict.dart'
    as _i154;
import 'package:billetudo/features/auth/domain/usecases/delete_account.dart'
    as _i498;
import 'package:billetudo/features/auth/domain/usecases/get_delete_account_scope.dart'
    as _i186;
import 'package:billetudo/features/auth/domain/usecases/merge_local_data.dart'
    as _i916;
import 'package:billetudo/features/auth/domain/usecases/resolve_account_conflict.dart'
    as _i8;
import 'package:billetudo/features/auth/domain/usecases/sign_in_with_apple.dart'
    as _i888;
import 'package:billetudo/features/auth/domain/usecases/sign_in_with_google.dart'
    as _i1044;
import 'package:billetudo/features/auth/domain/usecases/sign_out.dart'
    as _i1066;
import 'package:billetudo/features/auth/domain/usecases/sign_out_with_local_data_choice.dart'
    as _i675;
import 'package:billetudo/features/auth/domain/usecases/wait_for_first_sync_before_seeding.dart'
    as _i713;
import 'package:billetudo/features/auth/domain/usecases/watch_auth_session.dart'
    as _i716;
import 'package:billetudo/features/auth/domain/usecases/wipe_local_data.dart'
    as _i537;
import 'package:billetudo/features/auth/domain/usecases/wipe_local_data_after_deletion.dart'
    as _i633;
import 'package:billetudo/features/auth/presentation/cubit/auth_cubit.dart'
    as _i629;
import 'package:billetudo/features/auth/presentation/cubit/delete_account_cubit.dart'
    as _i140;
import 'package:billetudo/features/auth/presentation/cubit/login_cubit.dart'
    as _i271;
import 'package:billetudo/features/auth/presentation/cubit/merge_cubit.dart'
    as _i489;
import 'package:billetudo/features/auth/presentation/cubit/sign_out_sheet_cubit.dart'
    as _i446;
import 'package:billetudo/features/budgets/data/datasources/budgets_local_datasource.dart'
    as _i99;
import 'package:billetudo/features/budgets/data/repositories/budget_repository_impl.dart'
    as _i308;
import 'package:billetudo/features/budgets/domain/repositories/budget_repository.dart'
    as _i1023;
import 'package:billetudo/features/budgets/domain/services/budget_category_scope_resolver.dart'
    as _i795;
import 'package:billetudo/features/budgets/domain/services/budget_progress_calculator.dart'
    as _i685;
import 'package:billetudo/features/budgets/domain/services/zero_based_summary_calculator.dart'
    as _i529;
import 'package:billetudo/features/budgets/domain/usecases/cancel_budget_adjustment.dart'
    as _i1054;
import 'package:billetudo/features/budgets/domain/usecases/close_budget.dart'
    as _i1008;
import 'package:billetudo/features/budgets/domain/usecases/count_active_budgets.dart'
    as _i33;
import 'package:billetudo/features/budgets/domain/usecases/create_budget.dart'
    as _i526;
import 'package:billetudo/features/budgets/domain/usecases/delete_budget.dart'
    as _i210;
import 'package:billetudo/features/budgets/domain/usecases/get_active_budgets.dart'
    as _i674;
import 'package:billetudo/features/budgets/domain/usecases/get_archived_budgets.dart'
    as _i829;
import 'package:billetudo/features/budgets/domain/usecases/get_budget_by_id.dart'
    as _i871;
import 'package:billetudo/features/budgets/domain/usecases/get_budget_period_window_at.dart'
    as _i625;
import 'package:billetudo/features/budgets/domain/usecases/get_budget_progress.dart'
    as _i559;
import 'package:billetudo/features/budgets/domain/usecases/get_pending_budget_adjustment.dart'
    as _i641;
import 'package:billetudo/features/budgets/domain/usecases/get_zero_based_summary.dart'
    as _i458;
import 'package:billetudo/features/budgets/domain/usecases/reactivate_budget.dart'
    as _i405;
import 'package:billetudo/features/budgets/domain/usecases/reconcile_budget_scopes.dart'
    as _i613;
import 'package:billetudo/features/budgets/domain/usecases/schedule_budget_adjustment.dart'
    as _i919;
import 'package:billetudo/features/budgets/domain/usecases/update_budget.dart'
    as _i857;
import 'package:billetudo/features/budgets/domain/usecases/update_budget_adjustment.dart'
    as _i990;
import 'package:billetudo/features/budgets/domain/usecases/watch_featured_budget_progress.dart'
    as _i241;
import 'package:billetudo/features/budgets/domain/usecases/watch_global_monthly_budget_progress.dart'
    as _i139;
import 'package:billetudo/features/budgets/presentation/cubit/archived_budgets_cubit.dart'
    as _i635;
import 'package:billetudo/features/budgets/presentation/cubit/budget_detail_cubit.dart'
    as _i827;
import 'package:billetudo/features/budgets/presentation/cubit/budget_form_cubit.dart'
    as _i759;
import 'package:billetudo/features/budgets/presentation/cubit/budgets_list_cubit.dart'
    as _i244;
import 'package:billetudo/features/budgets/presentation/cubit/zero_based_summary_cubit.dart'
    as _i843;
import 'package:billetudo/features/capture/data/datasources/capture_background_preference_datasource.dart'
    as _i720;
import 'package:billetudo/features/capture/data/datasources/capture_method_channel_datasource.dart'
    as _i725;
import 'package:billetudo/features/capture/data/datasources/capture_offer_preference_datasource.dart'
    as _i287;
import 'package:billetudo/features/capture/data/datasources/capture_shortcut_channel_datasource.dart'
    as _i1003;
import 'package:billetudo/features/capture/data/datasources/issuer_rules_asset_datasource.dart'
    as _i405;
import 'package:billetudo/features/capture/data/datasources/issuer_settings_preference_datasource.dart'
    as _i715;
import 'package:billetudo/features/capture/data/datasources/manual_movement_attempt_preference_datasource.dart'
    as _i847;
import 'package:billetudo/features/capture/data/datasources/merchant_learning_local_datasource.dart'
    as _i777;
import 'package:billetudo/features/capture/data/datasources/pending_captures_local_datasource.dart'
    as _i791;
import 'package:billetudo/features/capture/data/repositories/capture_background_preferences_repository_impl.dart'
    as _i956;
import 'package:billetudo/features/capture/data/repositories/capture_learning_repository_impl.dart'
    as _i184;
import 'package:billetudo/features/capture/data/repositories/capture_offer_repository_impl.dart'
    as _i152;
import 'package:billetudo/features/capture/data/repositories/capture_shortcut_repository_impl.dart'
    as _i983;
import 'package:billetudo/features/capture/data/repositories/issuer_rules_repository_impl.dart'
    as _i330;
import 'package:billetudo/features/capture/data/repositories/issuer_settings_repository_impl.dart'
    as _i946;
import 'package:billetudo/features/capture/data/repositories/manual_movement_attempt_repository_impl.dart'
    as _i615;
import 'package:billetudo/features/capture/data/repositories/notification_capture_repository_impl.dart'
    as _i674;
import 'package:billetudo/features/capture/data/repositories/pending_capture_repository_impl.dart'
    as _i181;
import 'package:billetudo/features/capture/data/repositories/permission_handler_microphone_gate.dart'
    as _i1016;
import 'package:billetudo/features/capture/data/repositories/preferences_cloud_transcription_consent_store.dart'
    as _i1054;
import 'package:billetudo/features/capture/data/repositories/speech_to_text_recognizer.dart'
    as _i159;
import 'package:billetudo/features/capture/domain/repositories/capture_background_preferences_repository.dart'
    as _i200;
import 'package:billetudo/features/capture/domain/repositories/capture_learning_repository.dart'
    as _i415;
import 'package:billetudo/features/capture/domain/repositories/capture_offer_repository.dart'
    as _i872;
import 'package:billetudo/features/capture/domain/repositories/capture_shortcut_repository.dart'
    as _i223;
import 'package:billetudo/features/capture/domain/repositories/cloud_transcription_consent_store.dart'
    as _i149;
import 'package:billetudo/features/capture/domain/repositories/issuer_rules_repository.dart'
    as _i925;
import 'package:billetudo/features/capture/domain/repositories/issuer_settings_repository.dart'
    as _i824;
import 'package:billetudo/features/capture/domain/repositories/manual_movement_attempt_repository.dart'
    as _i576;
import 'package:billetudo/features/capture/domain/repositories/microphone_permission_gate.dart'
    as _i129;
import 'package:billetudo/features/capture/domain/repositories/notification_capture_repository.dart'
    as _i416;
import 'package:billetudo/features/capture/domain/repositories/pending_capture_repository.dart'
    as _i869;
import 'package:billetudo/features/capture/domain/repositories/speech_recognizer.dart'
    as _i312;
import 'package:billetudo/features/capture/domain/usecases/cancel_voice_capture.dart'
    as _i545;
import 'package:billetudo/features/capture/domain/usecases/confirm_pending_capture.dart'
    as _i185;
import 'package:billetudo/features/capture/domain/usecases/delete_all_capture_data.dart'
    as _i836;
import 'package:billetudo/features/capture/domain/usecases/disable_all_issuers.dart'
    as _i705;
import 'package:billetudo/features/capture/domain/usecases/discard_captures_before.dart'
    as _i456;
import 'package:billetudo/features/capture/domain/usecases/discard_pending_capture.dart'
    as _i371;
import 'package:billetudo/features/capture/domain/usecases/drain_and_ingest_captures.dart'
    as _i930;
import 'package:billetudo/features/capture/domain/usecases/drain_native_captures.dart'
    as _i117;
import 'package:billetudo/features/capture/domain/usecases/find_duplicate_candidates.dart'
    as _i810;
import 'package:billetudo/features/capture/domain/usecases/forget_capture_learning.dart'
    as _i867;
import 'package:billetudo/features/capture/domain/usecases/get_capture_background_health.dart'
    as _i804;
import 'package:billetudo/features/capture/domain/usecases/get_cloud_transcription_consent.dart'
    as _i553;
import 'package:billetudo/features/capture/domain/usecases/get_enabled_issuers.dart'
    as _i1036;
import 'package:billetudo/features/capture/domain/usecases/get_initial_capture_shortcut.dart'
    as _i461;
import 'package:billetudo/features/capture/domain/usecases/get_issuer_apps.dart'
    as _i464;
import 'package:billetudo/features/capture/domain/usecases/get_voice_capture_availability.dart'
    as _i184;
import 'package:billetudo/features/capture/domain/usecases/ingest_parsed_captures.dart'
    as _i954;
import 'package:billetudo/features/capture/domain/usecases/is_notification_access_granted.dart'
    as _i364;
import 'package:billetudo/features/capture/domain/usecases/is_notification_capture_supported.dart'
    as _i248;
import 'package:billetudo/features/capture/domain/usecases/learn_merchant_category.dart'
    as _i91;
import 'package:billetudo/features/capture/domain/usecases/link_issuer_account.dart'
    as _i274;
import 'package:billetudo/features/capture/domain/usecases/load_issuer_rules.dart'
    as _i133;
import 'package:billetudo/features/capture/domain/usecases/mark_capture_configured.dart'
    as _i283;
import 'package:billetudo/features/capture/domain/usecases/mark_notification_capture_offered.dart'
    as _i384;
import 'package:billetudo/features/capture/domain/usecases/open_capture_autostart_settings.dart'
    as _i1033;
import 'package:billetudo/features/capture/domain/usecases/open_microphone_settings.dart'
    as _i1073;
import 'package:billetudo/features/capture/domain/usecases/open_notification_access_settings.dart'
    as _i547;
import 'package:billetudo/features/capture/domain/usecases/parse_bank_notification.dart'
    as _i186;
import 'package:billetudo/features/capture/domain/usecases/parse_spoken_transaction.dart'
    as _i996;
import 'package:billetudo/features/capture/domain/usecases/purge_discarded_captures.dart'
    as _i725;
import 'package:billetudo/features/capture/domain/usecases/register_manual_movement_attempt.dart'
    as _i934;
import 'package:billetudo/features/capture/domain/usecases/request_battery_optimization_exemption.dart'
    as _i1068;
import 'package:billetudo/features/capture/domain/usecases/request_microphone_permission.dart'
    as _i695;
import 'package:billetudo/features/capture/domain/usecases/restore_pending_capture.dart'
    as _i917;
import 'package:billetudo/features/capture/domain/usecases/set_cloud_transcription_consent.dart'
    as _i615;
import 'package:billetudo/features/capture/domain/usecases/set_enabled_issuers.dart'
    as _i194;
import 'package:billetudo/features/capture/domain/usecases/set_issuer_enabled.dart'
    as _i348;
import 'package:billetudo/features/capture/domain/usecases/set_issuer_listening.dart'
    as _i293;
import 'package:billetudo/features/capture/domain/usecases/should_offer_notification_capture.dart'
    as _i348;
import 'package:billetudo/features/capture/domain/usecases/snooze_capture_background_alert.dart'
    as _i256;
import 'package:billetudo/features/capture/domain/usecases/start_voice_capture.dart'
    as _i1048;
import 'package:billetudo/features/capture/domain/usecases/stop_voice_capture.dart'
    as _i334;
import 'package:billetudo/features/capture/domain/usecases/suggest_account_for_capture.dart'
    as _i167;
import 'package:billetudo/features/capture/domain/usecases/suggest_category_for_merchant.dart'
    as _i1025;
import 'package:billetudo/features/capture/domain/usecases/turn_off_all_issuer_listening.dart'
    as _i288;
import 'package:billetudo/features/capture/domain/usecases/watch_capture_shortcuts.dart'
    as _i871;
import 'package:billetudo/features/capture/domain/usecases/watch_incoming_captures.dart'
    as _i536;
import 'package:billetudo/features/capture/domain/usecases/watch_issuer_catalog.dart'
    as _i739;
import 'package:billetudo/features/capture/domain/usecases/watch_pending_capture_count.dart'
    as _i179;
import 'package:billetudo/features/capture/domain/usecases/watch_pending_captures.dart'
    as _i593;
import 'package:billetudo/features/capture/domain/usecases/watch_voice_capture_updates.dart'
    as _i853;
import 'package:billetudo/features/capture/presentation/capture_ingest_observer.dart'
    as _i730;
import 'package:billetudo/features/capture/presentation/cubit/capture_background_cubit.dart'
    as _i923;
import 'package:billetudo/features/capture/presentation/cubit/capture_issuers_cubit.dart'
    as _i661;
import 'package:billetudo/features/capture/presentation/cubit/capture_permission_cubit.dart'
    as _i1024;
import 'package:billetudo/features/capture/presentation/cubit/capture_shortcut_cubit.dart'
    as _i959;
import 'package:billetudo/features/capture/presentation/cubit/capture_status_cubit.dart'
    as _i95;
import 'package:billetudo/features/capture/presentation/cubit/notices_cubit.dart'
    as _i166;
import 'package:billetudo/features/capture/presentation/cubit/pending_captures_cubit.dart'
    as _i1047;
import 'package:billetudo/features/capture/presentation/cubit/voice_capture_cubit.dart'
    as _i782;
import 'package:billetudo/features/categories/data/datasources/categories_local_datasource.dart'
    as _i151;
import 'package:billetudo/features/categories/data/datasources/category_seeds_remote_datasource.dart'
    as _i180;
import 'package:billetudo/features/categories/data/repositories/category_repository_impl.dart'
    as _i983;
import 'package:billetudo/features/categories/domain/repositories/category_repository.dart'
    as _i802;
import 'package:billetudo/features/categories/domain/usecases/create_category.dart'
    as _i885;
import 'package:billetudo/features/categories/domain/usecases/delete_category.dart'
    as _i968;
import 'package:billetudo/features/categories/domain/usecases/get_category.dart'
    as _i382;
import 'package:billetudo/features/categories/domain/usecases/get_category_deletion_impact.dart'
    as _i87;
import 'package:billetudo/features/categories/domain/usecases/get_category_subtree_ids.dart'
    as _i941;
import 'package:billetudo/features/categories/domain/usecases/get_most_used_categories.dart'
    as _i415;
import 'package:billetudo/features/categories/domain/usecases/reorder_categories.dart'
    as _i562;
import 'package:billetudo/features/categories/domain/usecases/restore_category.dart'
    as _i119;
import 'package:billetudo/features/categories/domain/usecases/seed_default_categories.dart'
    as _i693;
import 'package:billetudo/features/categories/domain/usecases/suggest_subcategory_icon.dart'
    as _i928;
import 'package:billetudo/features/categories/domain/usecases/update_category.dart'
    as _i275;
import 'package:billetudo/features/categories/domain/usecases/watch_categories.dart'
    as _i722;
import 'package:billetudo/features/categories/domain/usecases/watch_parent_candidates.dart'
    as _i172;
import 'package:billetudo/features/categories/presentation/cubit/categories_list_cubit.dart'
    as _i335;
import 'package:billetudo/features/categories/presentation/cubit/category_form_cubit.dart'
    as _i99;
import 'package:billetudo/features/categories/presentation/cubit/parent_category_picker_cubit.dart'
    as _i141;
import 'package:billetudo/features/debts/data/datasources/debts_local_datasource.dart'
    as _i907;
import 'package:billetudo/features/debts/data/repositories/debt_repository_impl.dart'
    as _i454;
import 'package:billetudo/features/debts/domain/repositories/debt_repository.dart'
    as _i932;
import 'package:billetudo/features/debts/domain/services/debt_balance_calculator.dart'
    as _i1013;
import 'package:billetudo/features/debts/domain/services/debt_interest_calculator.dart'
    as _i255;
import 'package:billetudo/features/debts/domain/usecases/accrue_interest.dart'
    as _i103;
import 'package:billetudo/features/debts/domain/usecases/close_debt.dart'
    as _i939;
import 'package:billetudo/features/debts/domain/usecases/create_debt.dart'
    as _i247;
import 'package:billetudo/features/debts/domain/usecases/create_debt_with_linked_movement.dart'
    as _i293;
import 'package:billetudo/features/debts/domain/usecases/create_debt_with_opening_movement.dart'
    as _i398;
import 'package:billetudo/features/debts/domain/usecases/delete_debt.dart'
    as _i644;
import 'package:billetudo/features/debts/domain/usecases/delete_debt_entry.dart'
    as _i789;
import 'package:billetudo/features/debts/domain/usecases/link_transaction_to_debt.dart'
    as _i980;
import 'package:billetudo/features/debts/domain/usecases/register_debt_cash_event.dart'
    as _i135;
import 'package:billetudo/features/debts/domain/usecases/register_debt_ledger_event.dart'
    as _i62;
import 'package:billetudo/features/debts/domain/usecases/restore_debt.dart'
    as _i108;
import 'package:billetudo/features/debts/domain/usecases/update_debt.dart'
    as _i779;
import 'package:billetudo/features/debts/domain/usecases/update_debt_balance.dart'
    as _i309;
import 'package:billetudo/features/debts/domain/usecases/update_debt_entry.dart'
    as _i316;
import 'package:billetudo/features/debts/domain/usecases/update_initial_movement.dart'
    as _i425;
import 'package:billetudo/features/debts/domain/usecases/watch_debt_detail.dart'
    as _i1003;
import 'package:billetudo/features/debts/domain/usecases/watch_debts.dart'
    as _i42;
import 'package:billetudo/features/debts/presentation/cubit/debt_detail_cubit.dart'
    as _i428;
import 'package:billetudo/features/debts/presentation/cubit/debt_entry_edit_cubit.dart'
    as _i420;
import 'package:billetudo/features/debts/presentation/cubit/debt_form_cubit.dart'
    as _i457;
import 'package:billetudo/features/debts/presentation/cubit/debt_link_cubit.dart'
    as _i916;
import 'package:billetudo/features/debts/presentation/cubit/debt_payment_cubit.dart'
    as _i414;
import 'package:billetudo/features/debts/presentation/cubit/debt_update_balance_cubit.dart'
    as _i170;
import 'package:billetudo/features/debts/presentation/cubit/debts_list_cubit.dart'
    as _i481;
import 'package:billetudo/features/goals/data/datasources/goal_quick_amounts_local_datasource.dart'
    as _i60;
import 'package:billetudo/features/goals/data/datasources/goals_local_datasource.dart'
    as _i822;
import 'package:billetudo/features/goals/data/repositories/goal_quick_amounts_repository_impl.dart'
    as _i327;
import 'package:billetudo/features/goals/data/repositories/goal_repository_impl.dart'
    as _i1066;
import 'package:billetudo/features/goals/domain/repositories/goal_quick_amounts_repository.dart'
    as _i34;
import 'package:billetudo/features/goals/domain/repositories/goal_repository.dart'
    as _i696;
import 'package:billetudo/features/goals/domain/services/goal_coherence_calculator.dart'
    as _i703;
import 'package:billetudo/features/goals/domain/services/goal_milestone_tracker.dart'
    as _i754;
import 'package:billetudo/features/goals/domain/services/goal_momentum_calculator.dart'
    as _i72;
import 'package:billetudo/features/goals/domain/services/goal_progress_calculator.dart'
    as _i903;
import 'package:billetudo/features/goals/domain/services/goal_projection_calculator.dart'
    as _i881;
import 'package:billetudo/features/goals/domain/usecases/archive_goal.dart'
    as _i695;
import 'package:billetudo/features/goals/domain/usecases/contribute_to_goal.dart'
    as _i1023;
import 'package:billetudo/features/goals/domain/usecases/create_goal.dart'
    as _i97;
import 'package:billetudo/features/goals/domain/usecases/create_goal_quick_amount.dart'
    as _i569;
import 'package:billetudo/features/goals/domain/usecases/create_goal_recurring_contribution.dart'
    as _i1017;
import 'package:billetudo/features/goals/domain/usecases/delete_goal.dart'
    as _i333;
import 'package:billetudo/features/goals/domain/usecases/delete_goal_quick_amount.dart'
    as _i1040;
import 'package:billetudo/features/goals/domain/usecases/get_goal_movement_accounts.dart'
    as _i34;
import 'package:billetudo/features/goals/domain/usecases/get_linkable_scheduled_payments.dart'
    as _i1061;
import 'package:billetudo/features/goals/domain/usecases/link_scheduled_payment_to_goal.dart'
    as _i861;
import 'package:billetudo/features/goals/domain/usecases/link_transaction_to_goal.dart'
    as _i933;
import 'package:billetudo/features/goals/domain/usecases/remove_goal_movement.dart'
    as _i525;
import 'package:billetudo/features/goals/domain/usecases/restore_goal.dart'
    as _i800;
import 'package:billetudo/features/goals/domain/usecases/unarchive_goal.dart'
    as _i14;
import 'package:billetudo/features/goals/domain/usecases/update_goal.dart'
    as _i436;
import 'package:billetudo/features/goals/domain/usecases/update_goal_movement.dart'
    as _i1000;
import 'package:billetudo/features/goals/domain/usecases/watch_archived_goals.dart'
    as _i711;
import 'package:billetudo/features/goals/domain/usecases/watch_goal_detail.dart'
    as _i678;
import 'package:billetudo/features/goals/domain/usecases/watch_goal_quick_amounts.dart'
    as _i492;
import 'package:billetudo/features/goals/domain/usecases/watch_goals.dart'
    as _i529;
import 'package:billetudo/features/goals/domain/usecases/withdraw_from_goal.dart'
    as _i1047;
import 'package:billetudo/features/goals/presentation/cubit/archived_goals_cubit.dart'
    as _i597;
import 'package:billetudo/features/goals/presentation/cubit/edit_goal_movement_cubit.dart'
    as _i511;
import 'package:billetudo/features/goals/presentation/cubit/goal_contribution_cubit.dart'
    as _i492;
import 'package:billetudo/features/goals/presentation/cubit/goal_detail_cubit.dart'
    as _i701;
import 'package:billetudo/features/goals/presentation/cubit/goal_form_cubit.dart'
    as _i253;
import 'package:billetudo/features/goals/presentation/cubit/goal_link_cubit.dart'
    as _i875;
import 'package:billetudo/features/goals/presentation/cubit/goal_movement_detail_cubit.dart'
    as _i143;
import 'package:billetudo/features/goals/presentation/cubit/goal_recurring_contribution_cubit.dart'
    as _i597;
import 'package:billetudo/features/goals/presentation/cubit/goals_list_cubit.dart'
    as _i29;
import 'package:billetudo/features/home/data/datasources/home_insight_event_local_datasource.dart'
    as _i89;
import 'package:billetudo/features/home/data/repositories/home_insight_event_repository_impl.dart'
    as _i783;
import 'package:billetudo/features/home/domain/repositories/home_insight_event_repository.dart'
    as _i504;
import 'package:billetudo/features/home/domain/usecases/dismiss_home_insight.dart'
    as _i589;
import 'package:billetudo/features/home/domain/usecases/record_home_insight_shown.dart'
    as _i332;
import 'package:billetudo/features/home/domain/usecases/watch_has_any_budget.dart'
    as _i738;
import 'package:billetudo/features/home/domain/usecases/watch_home_ai_insight.dart'
    as _i434;
import 'package:billetudo/features/home/domain/usecases/watch_month_transactions.dart'
    as _i426;
import 'package:billetudo/features/home/domain/usecases/watch_pending_scheduled_payment_count.dart'
    as _i196;
import 'package:billetudo/features/home/domain/usecases/watch_recent_transactions.dart'
    as _i188;
import 'package:billetudo/features/home/presentation/cubit/home_cubit.dart'
    as _i199;
import 'package:billetudo/features/import_export/data/datasources/backup_json_datasource.dart'
    as _i716;
import 'package:billetudo/features/import_export/data/datasources/backup_status_local_datasource.dart'
    as _i525;
import 'package:billetudo/features/import_export/data/datasources/csv_parser_datasource.dart'
    as _i997;
import 'package:billetudo/features/import_export/data/datasources/csv_writer_datasource.dart'
    as _i49;
import 'package:billetudo/features/import_export/data/datasources/export_local_datasource.dart'
    as _i505;
import 'package:billetudo/features/import_export/data/datasources/import_batches_local_datasource.dart'
    as _i545;
import 'package:billetudo/features/import_export/data/datasources/import_destinations_local_datasource.dart'
    as _i799;
import 'package:billetudo/features/import_export/data/datasources/mapping_templates_local_datasource.dart'
    as _i476;
import 'package:billetudo/features/import_export/data/datasources/zip_packager_datasource.dart'
    as _i672;
import 'package:billetudo/features/import_export/data/repositories/backup_repository_impl.dart'
    as _i393;
import 'package:billetudo/features/import_export/data/repositories/backup_status_repository_impl.dart'
    as _i220;
import 'package:billetudo/features/import_export/data/repositories/export_repository_impl.dart'
    as _i548;
import 'package:billetudo/features/import_export/data/repositories/import_batch_repository_impl.dart'
    as _i27;
import 'package:billetudo/features/import_export/data/repositories/import_repository_impl.dart'
    as _i719;
import 'package:billetudo/features/import_export/data/repositories/mapping_template_repository_impl.dart'
    as _i1025;
import 'package:billetudo/features/import_export/domain/repositories/backup_repository.dart'
    as _i418;
import 'package:billetudo/features/import_export/domain/repositories/backup_status_repository.dart'
    as _i24;
import 'package:billetudo/features/import_export/domain/repositories/export_repository.dart'
    as _i742;
import 'package:billetudo/features/import_export/domain/repositories/import_batch_repository.dart'
    as _i108;
import 'package:billetudo/features/import_export/domain/repositories/import_repository.dart'
    as _i447;
import 'package:billetudo/features/import_export/domain/repositories/mapping_template_repository.dart'
    as _i867;
import 'package:billetudo/features/import_export/domain/usecases/autodetect_column_mapping.dart'
    as _i505;
import 'package:billetudo/features/import_export/domain/usecases/confirm_import.dart'
    as _i601;
import 'package:billetudo/features/import_export/domain/usecases/create_full_backup.dart'
    as _i237;
import 'package:billetudo/features/import_export/domain/usecases/export_accounts_categories_csv.dart'
    as _i783;
import 'package:billetudo/features/import_export/domain/usecases/export_transactions_csv.dart'
    as _i527;
import 'package:billetudo/features/import_export/domain/usecases/get_existing_accounts_for_import.dart'
    as _i788;
import 'package:billetudo/features/import_export/domain/usecases/get_existing_root_categories_for_import.dart'
    as _i444;
import 'package:billetudo/features/import_export/domain/usecases/get_existing_subcategories_for_import.dart'
    as _i812;
import 'package:billetudo/features/import_export/domain/usecases/get_existing_tags_for_import.dart'
    as _i166;
import 'package:billetudo/features/import_export/domain/usecases/get_last_backup_saved_at.dart'
    as _i925;
import 'package:billetudo/features/import_export/domain/usecases/get_mapping_templates.dart'
    as _i542;
import 'package:billetudo/features/import_export/domain/usecases/mark_backup_saved.dart'
    as _i936;
import 'package:billetudo/features/import_export/domain/usecases/parse_backup_header.dart'
    as _i639;
import 'package:billetudo/features/import_export/domain/usecases/parse_csv_headers.dart'
    as _i894;
import 'package:billetudo/features/import_export/domain/usecases/preview_import.dart'
    as _i917;
import 'package:billetudo/features/import_export/domain/usecases/resolve_backup_id_conflicts.dart'
    as _i413;
import 'package:billetudo/features/import_export/domain/usecases/restore_backup.dart'
    as _i881;
import 'package:billetudo/features/import_export/domain/usecases/save_mapping_template.dart'
    as _i200;
import 'package:billetudo/features/import_export/domain/usecases/undo_import_batch.dart'
    as _i367;
import 'package:billetudo/features/import_export/domain/usecases/watch_import_batches.dart'
    as _i813;
import 'package:billetudo/features/import_export/domain/usecases/zip_export_files.dart'
    as _i480;
import 'package:billetudo/features/import_export/presentation/cubit/export_cubit.dart'
    as _i325;
import 'package:billetudo/features/import_export/presentation/cubit/import_batches_cubit.dart'
    as _i717;
import 'package:billetudo/features/import_export/presentation/cubit/import_export_hub_cubit.dart'
    as _i722;
import 'package:billetudo/features/import_export/presentation/cubit/import_flow_cubit.dart'
    as _i465;
import 'package:billetudo/features/import_export/presentation/cubit/restore_cubit.dart'
    as _i641;
import 'package:billetudo/features/import_export/presentation/cubit/save_copy_cubit.dart'
    as _i401;
import 'package:billetudo/features/improvement/domain/usecases/watch_goal_milestone_insights.dart'
    as _i1051;
import 'package:billetudo/features/improvement/domain/usecases/watch_insights.dart'
    as _i493;
import 'package:billetudo/features/improvement/domain/usecases/watch_pending_confirmation_insights.dart'
    as _i769;
import 'package:billetudo/features/improvement/domain/usecases/watch_upcoming_charge_insights.dart'
    as _i957;
import 'package:billetudo/features/improvement/presentation/cubit/insights_cubit.dart'
    as _i563;
import 'package:billetudo/features/onboarding/domain/usecases/complete_onboarding.dart'
    as _i522;
import 'package:billetudo/features/onboarding/domain/usecases/resolve_default_currency_for_locale.dart'
    as _i394;
import 'package:billetudo/features/onboarding/domain/usecases/should_show_onboarding.dart'
    as _i152;
import 'package:billetudo/features/onboarding/presentation/cubit/onboarding_flow_cubit.dart'
    as _i9;
import 'package:billetudo/features/reports/data/datasources/reports_local_datasource.dart'
    as _i584;
import 'package:billetudo/features/reports/data/repositories/reports_repository_impl.dart'
    as _i324;
import 'package:billetudo/features/reports/domain/repositories/reports_repository.dart'
    as _i776;
import 'package:billetudo/features/reports/domain/services/chart_access_guard.dart'
    as _i385;
import 'package:billetudo/features/reports/domain/services/resolve_effective_date_range.dart'
    as _i323;
import 'package:billetudo/features/reports/domain/usecases/watch_cashflow_report.dart'
    as _i137;
import 'package:billetudo/features/reports/domain/usecases/watch_category_breakdown_report.dart'
    as _i645;
import 'package:billetudo/features/reports/domain/usecases/watch_net_worth_report.dart'
    as _i1003;
import 'package:billetudo/features/reports/domain/usecases/watch_reports_dashboard.dart'
    as _i118;
import 'package:billetudo/features/reports/presentation/cubit/cashflow_cubit.dart'
    as _i966;
import 'package:billetudo/features/reports/presentation/cubit/category_breakdown_cubit.dart'
    as _i667;
import 'package:billetudo/features/reports/presentation/cubit/net_worth_cubit.dart'
    as _i723;
import 'package:billetudo/features/reports/presentation/cubit/reports_dashboard_cubit.dart'
    as _i805;
import 'package:billetudo/features/reports/presentation/cubit/reports_shell_cubit.dart'
    as _i364;
import 'package:billetudo/features/reports/presentation/utils/chart_export.dart'
    as _i70;
import 'package:billetudo/features/scheduled_payments/data/datasources/scheduled_payment_tags_local_datasource.dart'
    as _i276;
import 'package:billetudo/features/scheduled_payments/data/datasources/scheduled_payments_local_datasource.dart'
    as _i928;
import 'package:billetudo/features/scheduled_payments/data/repositories/scheduled_payment_repository_impl.dart'
    as _i9;
import 'package:billetudo/features/scheduled_payments/domain/repositories/scheduled_payment_repository.dart'
    as _i680;
import 'package:billetudo/features/scheduled_payments/domain/usecases/advance_scheduled_occurrence.dart'
    as _i325;
import 'package:billetudo/features/scheduled_payments/domain/usecases/cancel_scheduled_payment_reminder.dart'
    as _i288;
import 'package:billetudo/features/scheduled_payments/domain/usecases/confirm_scheduled_occurrence.dart'
    as _i1034;
import 'package:billetudo/features/scheduled_payments/domain/usecases/create_scheduled_payment.dart'
    as _i242;
import 'package:billetudo/features/scheduled_payments/domain/usecases/create_tag.dart'
    as _i877;
import 'package:billetudo/features/scheduled_payments/domain/usecases/delete_scheduled_payment.dart'
    as _i636;
import 'package:billetudo/features/scheduled_payments/domain/usecases/discard_unconfirmed_advance_occurrence.dart'
    as _i898;
import 'package:billetudo/features/scheduled_payments/domain/usecases/generate_due_scheduled_payments.dart'
    as _i747;
import 'package:billetudo/features/scheduled_payments/domain/usecases/get_finished_scheduled_payments.dart'
    as _i274;
import 'package:billetudo/features/scheduled_payments/domain/usecases/get_linkable_scheduled_payments.dart'
    as _i470;
import 'package:billetudo/features/scheduled_payments/domain/usecases/get_pending_occurrences.dart'
    as _i551;
import 'package:billetudo/features/scheduled_payments/domain/usecases/get_scheduled_payment_detail.dart'
    as _i470;
import 'package:billetudo/features/scheduled_payments/domain/usecases/get_scheduled_payment_history.dart'
    as _i49;
import 'package:billetudo/features/scheduled_payments/domain/usecases/get_scheduled_payments.dart'
    as _i265;
import 'package:billetudo/features/scheduled_payments/domain/usecases/get_tags.dart'
    as _i889;
import 'package:billetudo/features/scheduled_payments/domain/usecases/project_upcoming_occurrences.dart'
    as _i450;
import 'package:billetudo/features/scheduled_payments/domain/usecases/set_scheduled_payment_tags.dart'
    as _i452;
import 'package:billetudo/features/scheduled_payments/domain/usecases/skip_scheduled_occurrence.dart'
    as _i97;
import 'package:billetudo/features/scheduled_payments/domain/usecases/snooze_scheduled_occurrence.dart'
    as _i1009;
import 'package:billetudo/features/scheduled_payments/domain/usecases/sync_scheduled_payment_reminders.dart'
    as _i647;
import 'package:billetudo/features/scheduled_payments/domain/usecases/undo_skip_scheduled_occurrence.dart'
    as _i964;
import 'package:billetudo/features/scheduled_payments/domain/usecases/undo_snooze_scheduled_occurrence.dart'
    as _i319;
import 'package:billetudo/features/scheduled_payments/domain/usecases/update_scheduled_payment.dart'
    as _i843;
import 'package:billetudo/features/scheduled_payments/presentation/cubit/confirmation_sheet_cubit.dart'
    as _i385;
import 'package:billetudo/features/scheduled_payments/presentation/cubit/guided_review_cubit.dart'
    as _i414;
import 'package:billetudo/features/scheduled_payments/presentation/cubit/pending_occurrences_cubit.dart'
    as _i793;
import 'package:billetudo/features/scheduled_payments/presentation/cubit/scheduled_payment_detail_cubit.dart'
    as _i11;
import 'package:billetudo/features/scheduled_payments/presentation/cubit/scheduled_payment_form_cubit.dart'
    as _i117;
import 'package:billetudo/features/scheduled_payments/presentation/cubit/scheduled_payment_tag_picker_cubit.dart'
    as _i824;
import 'package:billetudo/features/scheduled_payments/presentation/cubit/scheduled_payments_list_cubit.dart'
    as _i458;
import 'package:billetudo/features/scheduled_payments/presentation/cubit/snooze_sheet_cubit.dart'
    as _i504;
import 'package:billetudo/features/settings/data/datasources/app_settings_local_datasource.dart'
    as _i95;
import 'package:billetudo/features/settings/data/repositories/app_settings_repository_impl.dart'
    as _i733;
import 'package:billetudo/features/settings/domain/repositories/app_settings_repository.dart'
    as _i487;
import 'package:billetudo/features/settings/domain/usecases/clear_ai_consent.dart'
    as _i377;
import 'package:billetudo/features/settings/domain/usecases/clear_featured_budget.dart'
    as _i594;
import 'package:billetudo/features/settings/domain/usecases/get_app_settings.dart'
    as _i182;
import 'package:billetudo/features/settings/domain/usecases/mark_ai_consent_accepted.dart'
    as _i1053;
import 'package:billetudo/features/settings/domain/usecases/set_ai_notes_access_enabled.dart'
    as _i117;
import 'package:billetudo/features/settings/domain/usecases/set_featured_budget.dart'
    as _i643;
import 'package:billetudo/features/settings/domain/usecases/set_onboarding_completed.dart'
    as _i528;
import 'package:billetudo/features/settings/domain/usecases/set_quick_access_order.dart'
    as _i785;
import 'package:billetudo/features/settings/domain/usecases/set_zero_based_enabled.dart'
    as _i636;
import 'package:billetudo/features/settings/presentation/cubit/app_settings_cubit.dart'
    as _i270;
import 'package:billetudo/features/settings/presentation/cubit/notification_settings_cubit.dart'
    as _i733;
import 'package:billetudo/features/transactions/data/datasources/tags_local_datasource.dart'
    as _i1008;
import 'package:billetudo/features/transactions/data/datasources/transactions_local_datasource.dart'
    as _i556;
import 'package:billetudo/features/transactions/data/repositories/tag_repository_impl.dart'
    as _i672;
import 'package:billetudo/features/transactions/data/repositories/transaction_repository_impl.dart'
    as _i10;
import 'package:billetudo/features/transactions/domain/repositories/tag_repository.dart'
    as _i716;
import 'package:billetudo/features/transactions/domain/repositories/transaction_repository.dart'
    as _i654;
import 'package:billetudo/features/transactions/domain/usecases/create_tag.dart'
    as _i281;
import 'package:billetudo/features/transactions/domain/usecases/create_transaction.dart'
    as _i990;
import 'package:billetudo/features/transactions/domain/usecases/delete_transaction.dart'
    as _i612;
import 'package:billetudo/features/transactions/domain/usecases/get_budget_period_at.dart'
    as _i788;
import 'package:billetudo/features/transactions/domain/usecases/get_transaction_edit_impact.dart'
    as _i604;
import 'package:billetudo/features/transactions/domain/usecases/has_any_transaction.dart'
    as _i296;
import 'package:billetudo/features/transactions/domain/usecases/restore_transaction.dart'
    as _i177;
import 'package:billetudo/features/transactions/domain/usecases/set_transaction_tags.dart'
    as _i460;
import 'package:billetudo/features/transactions/domain/usecases/update_transaction.dart'
    as _i885;
import 'package:billetudo/features/transactions/domain/usecases/watch_budget_period_options.dart'
    as _i479;
import 'package:billetudo/features/transactions/domain/usecases/watch_tags.dart'
    as _i121;
import 'package:billetudo/features/transactions/domain/usecases/watch_transaction_detail.dart'
    as _i276;
import 'package:billetudo/features/transactions/domain/usecases/watch_transactions.dart'
    as _i832;
import 'package:billetudo/features/transactions/presentation/cubit/account_filter_cubit.dart'
    as _i722;
import 'package:billetudo/features/transactions/presentation/cubit/budget_period_filter_cubit.dart'
    as _i244;
import 'package:billetudo/features/transactions/presentation/cubit/category_filter_cubit.dart'
    as _i315;
import 'package:billetudo/features/transactions/presentation/cubit/category_quick_picker_cubit.dart'
    as _i304;
import 'package:billetudo/features/transactions/presentation/cubit/tag_filter_cubit.dart'
    as _i506;
import 'package:billetudo/features/transactions/presentation/cubit/transaction_detail_cubit.dart'
    as _i774;
import 'package:billetudo/features/transactions/presentation/cubit/transaction_form_cubit.dart'
    as _i724;
import 'package:billetudo/features/transactions/presentation/cubit/transactions_list_cubit.dart'
    as _i536;
import 'package:billetudo/features/transactions/presentation/cubit/unified_filters_cubit.dart'
    as _i929;
import 'package:billetudo/features/tutorials/data/datasources/tutorial_views_local_datasource.dart'
    as _i808;
import 'package:billetudo/features/tutorials/data/repositories/tutorials_repository_impl.dart'
    as _i349;
import 'package:billetudo/features/tutorials/domain/repositories/tutorials_repository.dart'
    as _i747;
import 'package:billetudo/features/tutorials/domain/usecases/has_seen_tutorial.dart'
    as _i781;
import 'package:billetudo/features/tutorials/domain/usecases/mark_tutorial_seen.dart'
    as _i353;
import 'package:billetudo/features/tutorials/domain/usecases/reset_tutorials.dart'
    as _i970;
import 'package:billetudo/features/tutorials/domain/usecases/set_tutorials_enabled.dart'
    as _i134;
import 'package:billetudo/features/tutorials/domain/usecases/watch_help_enabled.dart'
    as _i895;
import 'package:billetudo/features/tutorials/presentation/cubit/tutorial_gate_cubit.dart'
    as _i829;
import 'package:billetudo/features/tutorials/presentation/utils/tutorial_navigation_guard.dart'
    as _i773;
import 'package:flutter/services.dart' as _i281;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:powersync/powersync.dart' as _i433;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.factory<_i186.ParseBankNotification>(
        () => const _i186.ParseBankNotification());
    gh.factory<_i996.ParseSpokenTransaction>(
        () => const _i996.ParseSpokenTransaction());
    gh.factory<_i505.AutodetectColumnMapping>(
        () => const _i505.AutodetectColumnMapping());
    gh.factory<_i394.ResolveDefaultCurrencyForLocale>(
        () => const _i394.ResolveDefaultCurrencyForLocale());
    gh.factory<_i450.ProjectUpcomingOccurrences>(
        () => const _i450.ProjectUpcomingOccurrences());
    gh.factory<_i604.GetTransactionEditImpact>(
        () => const _i604.GetTransactionEditImpact());
    gh.lazySingleton<_i433.PowerSyncDatabase>(
        () => registerModule.powerSyncDatabase());
    gh.lazySingleton<_i249.AppDatabase>(() => registerModule.appDatabase());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
        () => registerModule.secureStorage());
    gh.lazySingleton<_i474.CrashReporter>(() => registerModule.crashReporter());
    gh.lazySingleton<_i454.SupabaseClient>(
        () => registerModule.supabaseClient());
    gh.lazySingleton<_i460.SharedPreferencesAsync>(
        () => registerModule.sharedPreferencesAsync());
    gh.lazySingleton<_i53.LegalManifestRemoteDatasource>(
        () => _i53.LegalManifestRemoteDatasource());
    gh.lazySingleton<_i1013.GetChangedLegalDocuments>(
        () => const _i1013.GetChangedLegalDocuments());
    gh.lazySingleton<_i961.ShouldShowReacceptance>(
        () => const _i961.ShouldShowReacceptance());
    gh.lazySingleton<_i486.SecureClipboard>(() => _i486.SecureClipboard());
    gh.lazySingleton<_i1026.AiClientContextProvider>(
        () => _i1026.AiClientContextProvider());
    gh.lazySingleton<_i731.MoneyFormatter>(() => const _i731.MoneyFormatter());
    gh.lazySingleton<_i22.AppleAuthDatasource>(
        () => _i22.AppleAuthDatasource());
    gh.lazySingleton<_i235.GoogleAuthDatasource>(
        () => _i235.GoogleAuthDatasource());
    gh.lazySingleton<_i795.BudgetCategoryScopeResolver>(
        () => const _i795.BudgetCategoryScopeResolver());
    gh.lazySingleton<_i685.BudgetProgressCalculator>(
        () => const _i685.BudgetProgressCalculator());
    gh.lazySingleton<_i529.ZeroBasedSummaryCalculator>(
        () => const _i529.ZeroBasedSummaryCalculator());
    gh.lazySingleton<_i725.CaptureMethodChannelDatasource>(
        () => _i725.CaptureMethodChannelDatasource());
    gh.lazySingleton<_i405.IssuerRulesAssetDatasource>(
        () => const _i405.IssuerRulesAssetDatasource());
    gh.lazySingleton<_i1013.DebtBalanceCalculator>(
        () => const _i1013.DebtBalanceCalculator());
    gh.lazySingleton<_i255.DebtInterestCalculator>(
        () => const _i255.DebtInterestCalculator());
    gh.lazySingleton<_i703.GoalCoherenceCalculator>(
        () => const _i703.GoalCoherenceCalculator());
    gh.lazySingleton<_i754.GoalMilestoneTracker>(
        () => const _i754.GoalMilestoneTracker());
    gh.lazySingleton<_i72.GoalMomentumCalculator>(
        () => const _i72.GoalMomentumCalculator());
    gh.lazySingleton<_i903.GoalProgressCalculator>(
        () => const _i903.GoalProgressCalculator());
    gh.lazySingleton<_i881.GoalProjectionCalculator>(
        () => const _i881.GoalProjectionCalculator());
    gh.lazySingleton<_i997.CsvParserDatasource>(
        () => const _i997.CsvParserDatasource());
    gh.lazySingleton<_i49.CsvWriterDatasource>(
        () => const _i49.CsvWriterDatasource());
    gh.lazySingleton<_i672.ZipPackagerDatasource>(
        () => const _i672.ZipPackagerDatasource());
    gh.lazySingleton<_i385.ChartAccessGuard>(
        () => const _i385.ChartAccessGuard());
    gh.lazySingleton<_i323.ResolveEffectiveDateRange>(
        () => const _i323.ResolveEffectiveDateRange());
    gh.lazySingleton<_i70.ChartExport>(() => const _i70.ChartExport());
    gh.lazySingleton<_i773.TutorialNavigationGuard>(
        () => _i773.TutorialNavigationGuard());
    gh.factory<_i559.GetBudgetProgress>(() => _i559.GetBudgetProgress(
          gh<_i685.BudgetProgressCalculator>(),
          gh<_i450.ProjectUpcomingOccurrences>(),
        ));
    gh.lazySingleton<_i248.AccountFilterPreferenceDatasource>(() =>
        _i248.AccountFilterPreferenceDatasource(
            gh<_i460.SharedPreferencesAsync>()));
    gh.lazySingleton<_i554.DebtPaymentTogglePreferenceDatasource>(() =>
        _i554.DebtPaymentTogglePreferenceDatasource(
            gh<_i460.SharedPreferencesAsync>()));
    gh.lazySingleton<_i207.ThemePreferenceDatasource>(() =>
        _i207.ThemePreferenceDatasource(gh<_i460.SharedPreferencesAsync>()));
    gh.lazySingleton<_i464.EverSignedInDatasource>(
        () => _i464.EverSignedInDatasource(gh<_i460.SharedPreferencesAsync>()));
    gh.lazySingleton<_i720.CaptureBackgroundPreferenceDatasource>(() =>
        _i720.CaptureBackgroundPreferenceDatasource(
            gh<_i460.SharedPreferencesAsync>()));
    gh.lazySingleton<_i287.CaptureOfferPreferenceDatasource>(() =>
        _i287.CaptureOfferPreferenceDatasource(
            gh<_i460.SharedPreferencesAsync>()));
    gh.lazySingleton<_i715.IssuerSettingsPreferenceDatasource>(() =>
        _i715.IssuerSettingsPreferenceDatasource(
            gh<_i460.SharedPreferencesAsync>()));
    gh.lazySingleton<_i847.ManualMovementAttemptPreferenceDatasource>(() =>
        _i847.ManualMovementAttemptPreferenceDatasource(
            gh<_i460.SharedPreferencesAsync>()));
    gh.lazySingleton<_i525.BackupStatusLocalDatasource>(() =>
        _i525.BackupStatusLocalDatasource(gh<_i460.SharedPreferencesAsync>()));
    gh.lazySingleton<_i476.MappingTemplatesLocalDatasource>(() =>
        _i476.MappingTemplatesLocalDatasource(
            gh<_i460.SharedPreferencesAsync>()));
    gh.lazySingleton<_i1055.LegalCacheDirectory>(
        () => const _i1055.AppDocumentsLegalCacheDirectory());
    gh.lazySingleton<_i925.IssuerRulesRepository>(() =>
        _i330.IssuerRulesRepositoryImpl(
            gh<_i405.IssuerRulesAssetDatasource>()));
    gh.lazySingleton<_i129.MicrophonePermissionGate>(
        () => const _i1016.PermissionHandlerMicrophoneGate());
    gh.lazySingleton<_i200.BackupIdCollisionDatasource>(
        () => _i200.BackupIdCollisionDatasource(gh<_i454.SupabaseClient>()));
    gh.lazySingleton<_i636.AiRemoteDatasource>(
        () => _i636.AiRemoteDatasource(gh<_i454.SupabaseClient>()));
    gh.lazySingleton<_i827.AiReportRemoteDatasource>(
        () => _i827.AiReportRemoteDatasource(gh<_i454.SupabaseClient>()));
    gh.lazySingleton<_i226.SeedCategoryOwnershipRemoteDatasource>(() =>
        _i226.SeedCategoryOwnershipRemoteDatasource(
            gh<_i454.SupabaseClient>()));
    gh.lazySingleton<_i180.CategorySeedsRemoteDatasource>(
        () => _i180.CategorySeedsRemoteDatasource(gh<_i454.SupabaseClient>()));
    gh.factory<_i133.LoadIssuerRules>(
        () => _i133.LoadIssuerRules(gh<_i925.IssuerRulesRepository>()));
    gh.lazySingleton<_i312.SpeechRecognizer>(
        () => _i159.SpeechToTextRecognizer());
    gh.lazySingleton<_i281.MethodChannel>(
      () => registerModule.captureShortcutChannel(),
      instanceName: 'captureShortcutChannel',
    );
    gh.lazySingleton<_i598.NotificationMessages>(
        () => const _i872.LocalizedNotificationMessages());
    gh.lazySingleton<_i867.MappingTemplateRepository>(
        () => _i1025.MappingTemplateRepositoryImpl(
              gh<_i476.MappingTemplatesLocalDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i200.CaptureBackgroundPreferencesRepository>(
        () => _i956.CaptureBackgroundPreferencesRepositoryImpl(
              gh<_i720.CaptureBackgroundPreferenceDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i173.NotificationPreferences>(() =>
        _i275.SharedPreferencesNotificationPreferences(
            gh<_i460.SharedPreferencesAsync>()));
    gh.factory<_i256.SnoozeCaptureBackgroundAlert>(() =>
        _i256.SnoozeCaptureBackgroundAlert(
            gh<_i200.CaptureBackgroundPreferencesRepository>()));
    gh.lazySingleton<_i190.SyncOperationUploader>(
        () => _i257.SupabaseOperationUploader(gh<_i454.SupabaseClient>()));
    gh.lazySingleton<_i718.LocalDataOwnershipDatasource>(
        () => _i718.LocalDataOwnershipDatasource(
              gh<_i249.AppDatabase>(),
              gh<_i226.SeedCategoryOwnershipRemoteDatasource>(),
              gh<_i200.BackupIdCollisionDatasource>(),
            ));
    gh.lazySingleton<_i766.SyncStorageDirectory>(
        () => const _i766.AppDocumentsSyncStorageDirectory());
    gh.lazySingleton<_i149.CloudTranscriptionConsentStore>(() =>
        _i1054.PreferencesCloudTranscriptionConsentStore(
            gh<_i460.SharedPreferencesAsync>()));
    gh.lazySingleton<_i24.BackupStatusRepository>(
        () => _i220.BackupStatusRepositoryImpl(
              gh<_i525.BackupStatusLocalDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i407.ThemeModeCubit>(
        () => _i407.ThemeModeCubit(gh<_i207.ThemePreferenceDatasource>()));
    gh.lazySingleton<_i826.AiReportRepository>(() =>
        _i166.AiReportRepositoryImpl(gh<_i827.AiReportRemoteDatasource>()));
    gh.factory<_i545.CancelVoiceCapture>(
        () => _i545.CancelVoiceCapture(gh<_i312.SpeechRecognizer>()));
    gh.factory<_i334.StopVoiceCapture>(
        () => _i334.StopVoiceCapture(gh<_i312.SpeechRecognizer>()));
    gh.factory<_i853.WatchVoiceCaptureUpdates>(
        () => _i853.WatchVoiceCaptureUpdates(gh<_i312.SpeechRecognizer>()));
    gh.factory<_i308.ReadNotificationPreferences>(() =>
        _i308.ReadNotificationPreferences(gh<_i173.NotificationPreferences>()));
    gh.factory<_i860.SetNotificationKindEnabled>(() =>
        _i860.SetNotificationKindEnabled(gh<_i173.NotificationPreferences>()));
    gh.lazySingleton<_i824.IssuerSettingsRepository>(
        () => _i946.IssuerSettingsRepositoryImpl(
              gh<_i715.IssuerSettingsPreferenceDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i967.DataOwnershipClaimer>(() => registerModule
        .dataOwnershipClaimer(gh<_i718.LocalDataOwnershipDatasource>()));
    gh.lazySingleton<_i765.BackupIdCollisionResolver>(() => registerModule
        .backupIdCollisionResolver(gh<_i718.LocalDataOwnershipDatasource>()));
    gh.lazySingleton<_i811.SyncLogStore>(
        () => _i466.JsonSyncLogStore(gh<_i766.SyncStorageDirectory>()));
    gh.lazySingleton<_i666.SyncLogRepository>(() => _i133.SyncLogRepositoryImpl(
          gh<_i811.SyncLogStore>(),
          gh<_i474.CrashReporter>(),
        ));
    gh.factory<_i705.DisableAllIssuers>(
        () => _i705.DisableAllIssuers(gh<_i824.IssuerSettingsRepository>()));
    gh.factory<_i274.LinkIssuerAccount>(
        () => _i274.LinkIssuerAccount(gh<_i824.IssuerSettingsRepository>()));
    gh.factory<_i348.SetIssuerEnabled>(
        () => _i348.SetIssuerEnabled(gh<_i824.IssuerSettingsRepository>()));
    gh.factory<_i739.WatchIssuerCatalog>(
        () => _i739.WatchIssuerCatalog(gh<_i824.IssuerSettingsRepository>()));
    gh.lazySingleton<_i568.SyncQuarantineStore>(
        () => _i312.JsonSyncQuarantineStore(gh<_i766.SyncStorageDirectory>()));
    gh.lazySingleton<_i1034.SecureStorageService>(
        () => _i1034.SecureStorageService(gh<_i558.FlutterSecureStorage>()));
    gh.lazySingleton<_i533.AccountsLocalDatasource>(
        () => _i533.AccountsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i981.AiHistoryLocalDatasource>(
        () => _i981.AiHistoryLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i493.AiInsightConversationLocalDatasource>(() =>
        _i493.AiInsightConversationLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i959.LocalDataConflictDatasource>(
        () => _i959.LocalDataConflictDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i835.LocalDataSummaryDatasource>(
        () => _i835.LocalDataSummaryDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i99.BudgetsLocalDatasource>(
        () => _i99.BudgetsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i777.MerchantLearningLocalDatasource>(
        () => _i777.MerchantLearningLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i791.PendingCapturesLocalDatasource>(
        () => _i791.PendingCapturesLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i151.CategoriesLocalDatasource>(
        () => _i151.CategoriesLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i907.DebtsLocalDatasource>(
        () => _i907.DebtsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i60.GoalQuickAmountsLocalDatasource>(
        () => _i60.GoalQuickAmountsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i822.GoalsLocalDatasource>(
        () => _i822.GoalsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i89.HomeInsightEventLocalDatasource>(
        () => _i89.HomeInsightEventLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i505.ExportLocalDatasource>(
        () => _i505.ExportLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i545.ImportBatchesLocalDatasource>(
        () => _i545.ImportBatchesLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i799.ImportDestinationsLocalDatasource>(
        () => _i799.ImportDestinationsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i584.ReportsLocalDatasource>(
        () => _i584.ReportsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i276.ScheduledPaymentTagsLocalDatasource>(() =>
        _i276.ScheduledPaymentTagsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i928.ScheduledPaymentsLocalDatasource>(
        () => _i928.ScheduledPaymentsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i95.AppSettingsLocalDatasource>(
        () => _i95.AppSettingsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i1008.TagsLocalDatasource>(
        () => _i1008.TagsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i556.TransactionsLocalDatasource>(
        () => _i556.TransactionsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i808.TutorialViewsLocalDatasource>(
        () => _i808.TutorialViewsLocalDatasource(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i869.PendingCaptureRepository>(
        () => _i181.PendingCaptureRepositoryImpl(
              gh<_i791.PendingCapturesLocalDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i400.SyncQuarantineRepository>(
        () => _i850.SyncQuarantineRepositoryImpl(
              gh<_i568.SyncQuarantineStore>(),
              gh<_i190.SyncOperationUploader>(),
              gh<_i666.SyncLogRepository>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i130.SyncStatusSource>(
        () => _i358.PowerSyncStatusSource(gh<_i433.PowerSyncDatabase>()));
    gh.lazySingleton<_i390.SyncRetryLedgerStore>(
        () => _i646.JsonSyncRetryLedgerStore(gh<_i766.SyncStorageDirectory>()));
    gh.lazySingleton<_i680.ScheduledPaymentRepository>(
        () => _i9.ScheduledPaymentRepositoryImpl(
              gh<_i928.ScheduledPaymentsLocalDatasource>(),
              gh<_i276.ScheduledPaymentTagsLocalDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.factory<_i192.DiscardAllQuarantinedOperations>(() =>
        _i192.DiscardAllQuarantinedOperations(
            gh<_i400.SyncQuarantineRepository>()));
    gh.factory<_i427.DiscardQuarantinedOperation>(() =>
        _i427.DiscardQuarantinedOperation(
            gh<_i400.SyncQuarantineRepository>()));
    gh.factory<_i783.GetQuarantinedOperations>(() =>
        _i783.GetQuarantinedOperations(gh<_i400.SyncQuarantineRepository>()));
    gh.factory<_i883.RetryAllQuarantinedOperations>(() =>
        _i883.RetryAllQuarantinedOperations(
            gh<_i400.SyncQuarantineRepository>()));
    gh.factory<_i215.RetryQuarantinedOperation>(() =>
        _i215.RetryQuarantinedOperation(gh<_i400.SyncQuarantineRepository>()));
    gh.factory<_i239.WatchQuarantinedOperations>(() =>
        _i239.WatchQuarantinedOperations(gh<_i400.SyncQuarantineRepository>()));
    gh.factory<_i623.ClearSyncLog>(
        () => _i623.ClearSyncLog(gh<_i666.SyncLogRepository>()));
    gh.factory<_i177.ExportSyncLog>(
        () => _i177.ExportSyncLog(gh<_i666.SyncLogRepository>()));
    gh.factory<_i77.WatchSyncLog>(
        () => _i77.WatchSyncLog(gh<_i666.SyncLogRepository>()));
    gh.lazySingleton<_i872.CaptureOfferRepository>(
        () => _i152.CaptureOfferRepositoryImpl(
              gh<_i287.CaptureOfferPreferenceDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i416.NotificationCaptureRepository>(() =>
        _i674.NotificationCaptureRepositoryImpl(
            gh<_i725.CaptureMethodChannelDatasource>()));
    gh.lazySingleton<_i576.ManualMovementAttemptRepository>(
        () => _i615.ManualMovementAttemptRepositoryImpl(
              gh<_i847.ManualMovementAttemptPreferenceDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i239.NotificationScheduler>(() =>
        _i996.LocalNotificationScheduler(gh<_i598.NotificationMessages>()));
    gh.lazySingleton<_i395.AiInsightConversationRepository>(
        () => _i109.AiInsightConversationRepositoryImpl(
              gh<_i493.AiInsightConversationLocalDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i509.NoteSuggestionsRepository>(
        () => _i670.NoteSuggestionsRepositoryImpl(gh<_i249.AppDatabase>()));
    gh.lazySingleton<_i447.ImportRepository>(() => _i719.ImportRepositoryImpl(
          gh<_i997.CsvParserDatasource>(),
          gh<_i799.ImportDestinationsLocalDatasource>(),
          gh<_i545.ImportBatchesLocalDatasource>(),
        ));
    gh.lazySingleton<_i415.CaptureLearningRepository>(
        () => _i184.CaptureLearningRepositoryImpl(
              gh<_i777.MerchantLearningLocalDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i179.AiHistoryRepository>(
        () => _i99.AiHistoryRepositoryImpl(
              gh<_i981.AiHistoryLocalDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i1055.LegalDocumentsCacheDatasource>(() =>
        _i1055.LegalDocumentsCacheDatasource(gh<_i1055.LegalCacheDirectory>()));
    gh.lazySingleton<_i776.ReportsRepository>(() => _i324.ReportsRepositoryImpl(
          gh<_i584.ReportsLocalDatasource>(),
          gh<_i323.ResolveEffectiveDateRange>(),
          gh<_i1013.DebtBalanceCalculator>(),
          gh<_i474.CrashReporter>(),
        ));
    gh.factory<_i934.RegisterManualMovementAttempt>(() =>
        _i934.RegisterManualMovementAttempt(
            gh<_i576.ManualMovementAttemptRepository>()));
    gh.lazySingleton<_i34.GoalQuickAmountsRepository>(
        () => _i327.GoalQuickAmountsRepositoryImpl(
              gh<_i60.GoalQuickAmountsLocalDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i612.AccountNumberLocalDatasource>(() =>
        _i612.AccountNumberLocalDatasource(gh<_i1034.SecureStorageService>()));
    gh.factory<_i413.ResolveBackupIdConflicts>(() =>
        _i413.ResolveBackupIdConflicts(gh<_i765.BackupIdCollisionResolver>()));
    gh.factory<_i542.GetMappingTemplates>(
        () => _i542.GetMappingTemplates(gh<_i867.MappingTemplateRepository>()));
    gh.factory<_i200.SaveMappingTemplate>(
        () => _i200.SaveMappingTemplate(gh<_i867.MappingTemplateRepository>()));
    gh.factory<_i293.SetIssuerListening>(() => _i293.SetIssuerListening(
          gh<_i416.NotificationCaptureRepository>(),
          gh<_i824.IssuerSettingsRepository>(),
        ));
    gh.factory<_i288.TurnOffAllIssuerListening>(
        () => _i288.TurnOffAllIssuerListening(
              gh<_i416.NotificationCaptureRepository>(),
              gh<_i824.IssuerSettingsRepository>(),
            ));
    gh.factory<_i142.GetConversationForInsight>(() =>
        _i142.GetConversationForInsight(
            gh<_i395.AiInsightConversationRepository>()));
    gh.factory<_i146.LinkInsightToConversation>(() =>
        _i146.LinkInsightToConversation(
            gh<_i395.AiInsightConversationRepository>()));
    gh.factory<_i137.WatchCashflowReport>(
        () => _i137.WatchCashflowReport(gh<_i776.ReportsRepository>()));
    gh.factory<_i645.WatchCategoryBreakdownReport>(() =>
        _i645.WatchCategoryBreakdownReport(gh<_i776.ReportsRepository>()));
    gh.factory<_i1003.WatchNetWorthReport>(
        () => _i1003.WatchNetWorthReport(gh<_i776.ReportsRepository>()));
    gh.factory<_i196.WatchPendingScheduledPaymentCount>(() =>
        _i196.WatchPendingScheduledPaymentCount(
            gh<_i680.ScheduledPaymentRepository>()));
    gh.factory<_i325.AdvanceScheduledOccurrence>(() =>
        _i325.AdvanceScheduledOccurrence(
            gh<_i680.ScheduledPaymentRepository>()));
    gh.factory<_i877.CreateTag>(
        () => _i877.CreateTag(gh<_i680.ScheduledPaymentRepository>()));
    gh.factory<_i898.DiscardUnconfirmedAdvanceOccurrence>(() =>
        _i898.DiscardUnconfirmedAdvanceOccurrence(
            gh<_i680.ScheduledPaymentRepository>()));
    gh.factory<_i274.GetFinishedScheduledPayments>(() =>
        _i274.GetFinishedScheduledPayments(
            gh<_i680.ScheduledPaymentRepository>()));
    gh.factory<_i470.GetLinkableScheduledPayments>(() =>
        _i470.GetLinkableScheduledPayments(
            gh<_i680.ScheduledPaymentRepository>()));
    gh.factory<_i551.GetPendingOccurrences>(() =>
        _i551.GetPendingOccurrences(gh<_i680.ScheduledPaymentRepository>()));
    gh.factory<_i470.GetScheduledPaymentDetail>(() =>
        _i470.GetScheduledPaymentDetail(
            gh<_i680.ScheduledPaymentRepository>()));
    gh.factory<_i49.GetScheduledPaymentHistory>(() =>
        _i49.GetScheduledPaymentHistory(
            gh<_i680.ScheduledPaymentRepository>()));
    gh.factory<_i889.GetTags>(
        () => _i889.GetTags(gh<_i680.ScheduledPaymentRepository>()));
    gh.factory<_i452.SetScheduledPaymentTags>(() =>
        _i452.SetScheduledPaymentTags(gh<_i680.ScheduledPaymentRepository>()));
    gh.factory<_i897.SyncLogCubit>(() => _i897.SyncLogCubit(
          gh<_i77.WatchSyncLog>(),
          gh<_i177.ExportSyncLog>(),
        ));
    gh.lazySingleton<_i136.SyncRetryWatchdog>(
        () => _i136.SyncRetryWatchdog(gh<_i390.SyncRetryLedgerStore>()));
    gh.lazySingleton<_i716.BackupJsonDatasource>(
        () => _i716.BackupJsonDatasource(
              gh<_i249.AppDatabase>(),
              gh<_i967.DataOwnershipClaimer>(),
              gh<_i454.SupabaseClient>(),
              gh<_i413.ResolveBackupIdConflicts>(),
            ));
    gh.lazySingleton<_i108.ImportBatchRepository>(
        () => _i27.ImportBatchRepositoryImpl(
              gh<_i545.ImportBatchesLocalDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.factory<_i1073.OpenMicrophoneSettings>(() =>
        _i1073.OpenMicrophoneSettings(gh<_i129.MicrophonePermissionGate>()));
    gh.factory<_i695.RequestMicrophonePermission>(() =>
        _i695.RequestMicrophonePermission(
            gh<_i129.MicrophonePermissionGate>()));
    gh.factory<_i824.ScheduledPaymentTagPickerCubit>(
        () => _i824.ScheduledPaymentTagPickerCubit(
              gh<_i889.GetTags>(),
              gh<_i877.CreateTag>(),
            ));
    gh.lazySingleton<_i716.TagRepository>(() => _i672.TagRepositoryImpl(
          gh<_i1008.TagsLocalDatasource>(),
          gh<_i474.CrashReporter>(),
        ));
    gh.lazySingleton<_i747.TutorialsRepository>(() =>
        _i349.TutorialsRepositoryImpl(
            gh<_i808.TutorialViewsLocalDatasource>()));
    gh.lazySingleton<_i802.CategoryRepository>(
        () => _i983.CategoryRepositoryImpl(
              gh<_i151.CategoriesLocalDatasource>(),
              gh<_i180.CategorySeedsRemoteDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i872.PowerSyncConnector>(() => _i872.PowerSyncConnector(
          gh<_i454.SupabaseClient>(),
          gh<_i190.SyncOperationUploader>(),
          gh<_i400.SyncQuarantineRepository>(),
          gh<_i666.SyncLogRepository>(),
          gh<_i474.CrashReporter>(),
          gh<_i136.SyncRetryWatchdog>(),
        ));
    gh.lazySingleton<_i504.HomeInsightEventRepository>(
        () => _i783.HomeInsightEventRepositoryImpl(
              gh<_i89.HomeInsightEventLocalDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.lazySingleton<_i742.ExportRepository>(() => _i548.ExportRepositoryImpl(
          gh<_i505.ExportLocalDatasource>(),
          gh<_i49.CsvWriterDatasource>(),
          gh<_i672.ZipPackagerDatasource>(),
        ));
    gh.factory<_i184.GetVoiceCaptureAvailability>(
        () => _i184.GetVoiceCaptureAvailability(
              gh<_i312.SpeechRecognizer>(),
              gh<_i129.MicrophonePermissionGate>(),
            ));
    gh.factory<_i1048.StartVoiceCapture>(() => _i1048.StartVoiceCapture(
          gh<_i312.SpeechRecognizer>(),
          gh<_i129.MicrophonePermissionGate>(),
        ));
    gh.lazySingleton<_i1003.CaptureShortcutChannelDatasource>(() =>
        _i1003.CaptureShortcutChannelDatasource(
            gh<_i281.MethodChannel>(instanceName: 'captureShortcutChannel')));
    gh.factory<_i667.CategoryBreakdownCubit>(() =>
        _i667.CategoryBreakdownCubit(gh<_i645.WatchCategoryBreakdownReport>()));
    gh.factory<_i885.CreateCategory>(
        () => _i885.CreateCategory(gh<_i802.CategoryRepository>()));
    gh.factory<_i968.DeleteCategory>(
        () => _i968.DeleteCategory(gh<_i802.CategoryRepository>()));
    gh.factory<_i382.GetCategory>(
        () => _i382.GetCategory(gh<_i802.CategoryRepository>()));
    gh.factory<_i87.GetCategoryDeletionImpact>(
        () => _i87.GetCategoryDeletionImpact(gh<_i802.CategoryRepository>()));
    gh.factory<_i941.GetCategorySubtreeIds>(
        () => _i941.GetCategorySubtreeIds(gh<_i802.CategoryRepository>()));
    gh.factory<_i415.GetMostUsedCategories>(
        () => _i415.GetMostUsedCategories(gh<_i802.CategoryRepository>()));
    gh.factory<_i562.ReorderCategories>(
        () => _i562.ReorderCategories(gh<_i802.CategoryRepository>()));
    gh.factory<_i119.RestoreCategory>(
        () => _i119.RestoreCategory(gh<_i802.CategoryRepository>()));
    gh.factory<_i928.SuggestSubcategoryIcon>(
        () => _i928.SuggestSubcategoryIcon(gh<_i802.CategoryRepository>()));
    gh.factory<_i275.UpdateCategory>(
        () => _i275.UpdateCategory(gh<_i802.CategoryRepository>()));
    gh.factory<_i722.WatchCategories>(
        () => _i722.WatchCategories(gh<_i802.CategoryRepository>()));
    gh.factory<_i172.WatchParentCandidates>(
        () => _i172.WatchParentCandidates(gh<_i802.CategoryRepository>()));
    gh.factory<_i335.CategoriesListCubit>(() => _i335.CategoriesListCubit(
          gh<_i722.WatchCategories>(),
          gh<_i562.ReorderCategories>(),
        ));
    gh.factory<_i315.CategoryFilterCubit>(
        () => _i315.CategoryFilterCubit(gh<_i722.WatchCategories>()));
    gh.factory<_i782.AppendAiMessage>(
        () => _i782.AppendAiMessage(gh<_i179.AiHistoryRepository>()));
    gh.factory<_i11.ClearAiHistory>(
        () => _i11.ClearAiHistory(gh<_i179.AiHistoryRepository>()));
    gh.factory<_i562.ClearAllAiHistory>(
        () => _i562.ClearAllAiHistory(gh<_i179.AiHistoryRepository>()));
    gh.factory<_i61.ResumeOrCreateAiConversation>(() =>
        _i61.ResumeOrCreateAiConversation(gh<_i179.AiHistoryRepository>()));
    gh.factory<_i196.StartNewAiConversation>(
        () => _i196.StartNewAiConversation(gh<_i179.AiHistoryRepository>()));
    gh.factory<_i723.UpdateAiProposalStatus>(
        () => _i723.UpdateAiProposalStatus(gh<_i179.AiHistoryRepository>()));
    gh.factory<_i1039.WatchAiConversations>(
        () => _i1039.WatchAiConversations(gh<_i179.AiHistoryRepository>()));
    gh.factory<_i817.WatchAiMessages>(
        () => _i817.WatchAiMessages(gh<_i179.AiHistoryRepository>()));
    gh.factory<_i810.FindDuplicateCandidates>(
        () => _i810.FindDuplicateCandidates(
              gh<_i869.PendingCaptureRepository>(),
              gh<_i824.IssuerSettingsRepository>(),
            ));
    gh.factory<_i167.SuggestAccountForCapture>(
        () => _i167.SuggestAccountForCapture(
              gh<_i869.PendingCaptureRepository>(),
              gh<_i824.IssuerSettingsRepository>(),
            ));
    gh.factory<_i304.CategoryQuickPickerCubit>(
        () => _i304.CategoryQuickPickerCubit(
              gh<_i415.GetMostUsedCategories>(),
              gh<_i382.GetCategory>(),
            ));
    gh.factory<_i867.ForgetCaptureLearning>(() =>
        _i867.ForgetCaptureLearning(gh<_i415.CaptureLearningRepository>()));
    gh.factory<_i91.LearnMerchantCategory>(() =>
        _i91.LearnMerchantCategory(gh<_i415.CaptureLearningRepository>()));
    gh.factory<_i1025.SuggestCategoryForMerchant>(() =>
        _i1025.SuggestCategoryForMerchant(
            gh<_i415.CaptureLearningRepository>()));
    gh.factory<_i553.GetCloudTranscriptionConsent>(() =>
        _i553.GetCloudTranscriptionConsent(
            gh<_i149.CloudTranscriptionConsentStore>()));
    gh.factory<_i615.SetCloudTranscriptionConsent>(() =>
        _i615.SetCloudTranscriptionConsent(
            gh<_i149.CloudTranscriptionConsentStore>()));
    gh.factory<_i281.CreateTag>(
        () => _i281.CreateTag(gh<_i716.TagRepository>()));
    gh.factory<_i121.WatchTags>(
        () => _i121.WatchTags(gh<_i716.TagRepository>()));
    gh.factory<_i836.DeleteAllCaptureData>(() => _i836.DeleteAllCaptureData(
          gh<_i869.PendingCaptureRepository>(),
          gh<_i415.CaptureLearningRepository>(),
        ));
    gh.lazySingleton<_i173.LocalDataWipeDatasource>(
        () => _i173.LocalDataWipeDatasource(
              gh<_i433.PowerSyncDatabase>(),
              gh<_i400.SyncQuarantineRepository>(),
              gh<_i390.SyncRetryLedgerStore>(),
              gh<_i666.SyncLogRepository>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.factory<_i647.SyncScheduledPaymentReminders>(
        () => _i647.SyncScheduledPaymentReminders(
              gh<_i680.ScheduledPaymentRepository>(),
              gh<_i239.NotificationScheduler>(),
              gh<_i173.NotificationPreferences>(),
              gh<_i598.NotificationMessages>(),
            ));
    gh.lazySingleton<_i691.SyncStatusRepository>(
        () => _i975.SyncStatusRepositoryImpl(
              gh<_i130.SyncStatusSource>(),
              gh<_i400.SyncQuarantineRepository>(),
            ));
    gh.factory<_i804.GetCaptureBackgroundHealth>(
        () => _i804.GetCaptureBackgroundHealth(
              gh<_i416.NotificationCaptureRepository>(),
              gh<_i200.CaptureBackgroundPreferencesRepository>(),
            ));
    gh.factory<_i283.MarkCaptureConfigured>(() => _i283.MarkCaptureConfigured(
          gh<_i416.NotificationCaptureRepository>(),
          gh<_i200.CaptureBackgroundPreferencesRepository>(),
        ));
    gh.factory<_i925.GetLastBackupSavedAt>(
        () => _i925.GetLastBackupSavedAt(gh<_i24.BackupStatusRepository>()));
    gh.factory<_i936.MarkBackupSaved>(
        () => _i936.MarkBackupSaved(gh<_i24.BackupStatusRepository>()));
    gh.lazySingleton<_i487.AppSettingsRepository>(() =>
        _i733.AppSettingsRepositoryImpl(gh<_i95.AppSettingsLocalDatasource>()));
    gh.factory<_i117.DrainNativeCaptures>(() =>
        _i117.DrainNativeCaptures(gh<_i416.NotificationCaptureRepository>()));
    gh.factory<_i1036.GetEnabledIssuers>(() =>
        _i1036.GetEnabledIssuers(gh<_i416.NotificationCaptureRepository>()));
    gh.factory<_i464.GetIssuerApps>(
        () => _i464.GetIssuerApps(gh<_i416.NotificationCaptureRepository>()));
    gh.factory<_i364.IsNotificationAccessGranted>(() =>
        _i364.IsNotificationAccessGranted(
            gh<_i416.NotificationCaptureRepository>()));
    gh.factory<_i248.IsNotificationCaptureSupported>(() =>
        _i248.IsNotificationCaptureSupported(
            gh<_i416.NotificationCaptureRepository>()));
    gh.factory<_i1033.OpenCaptureAutostartSettings>(() =>
        _i1033.OpenCaptureAutostartSettings(
            gh<_i416.NotificationCaptureRepository>()));
    gh.factory<_i547.OpenNotificationAccessSettings>(() =>
        _i547.OpenNotificationAccessSettings(
            gh<_i416.NotificationCaptureRepository>()));
    gh.factory<_i1068.RequestBatteryOptimizationExemption>(() =>
        _i1068.RequestBatteryOptimizationExemption(
            gh<_i416.NotificationCaptureRepository>()));
    gh.factory<_i194.SetEnabledIssuers>(() =>
        _i194.SetEnabledIssuers(gh<_i416.NotificationCaptureRepository>()));
    gh.factory<_i536.WatchIncomingCaptures>(() =>
        _i536.WatchIncomingCaptures(gh<_i416.NotificationCaptureRepository>()));
    gh.factory<_i601.ConfirmImport>(
        () => _i601.ConfirmImport(gh<_i447.ImportRepository>()));
    gh.factory<_i788.GetExistingAccountsForImport>(
        () => _i788.GetExistingAccountsForImport(gh<_i447.ImportRepository>()));
    gh.factory<_i444.GetExistingRootCategoriesForImport>(() =>
        _i444.GetExistingRootCategoriesForImport(gh<_i447.ImportRepository>()));
    gh.factory<_i812.GetExistingSubcategoriesForImport>(() =>
        _i812.GetExistingSubcategoriesForImport(gh<_i447.ImportRepository>()));
    gh.factory<_i166.GetExistingTagsForImport>(
        () => _i166.GetExistingTagsForImport(gh<_i447.ImportRepository>()));
    gh.factory<_i894.ParseCsvHeaders>(
        () => _i894.ParseCsvHeaders(gh<_i447.ImportRepository>()));
    gh.factory<_i917.PreviewImport>(
        () => _i917.PreviewImport(gh<_i447.ImportRepository>()));
    gh.factory<_i384.MarkNotificationCaptureOffered>(() =>
        _i384.MarkNotificationCaptureOffered(
            gh<_i872.CaptureOfferRepository>()));
    gh.factory<_i377.ClearAiConsent>(
        () => _i377.ClearAiConsent(gh<_i487.AppSettingsRepository>()));
    gh.factory<_i594.ClearFeaturedBudget>(
        () => _i594.ClearFeaturedBudget(gh<_i487.AppSettingsRepository>()));
    gh.factory<_i182.GetAppSettings>(
        () => _i182.GetAppSettings(gh<_i487.AppSettingsRepository>()));
    gh.factory<_i1053.MarkAiConsentAccepted>(
        () => _i1053.MarkAiConsentAccepted(gh<_i487.AppSettingsRepository>()));
    gh.factory<_i117.SetAiNotesAccessEnabled>(
        () => _i117.SetAiNotesAccessEnabled(gh<_i487.AppSettingsRepository>()));
    gh.factory<_i643.SetFeaturedBudget>(
        () => _i643.SetFeaturedBudget(gh<_i487.AppSettingsRepository>()));
    gh.factory<_i528.SetOnboardingCompleted>(
        () => _i528.SetOnboardingCompleted(gh<_i487.AppSettingsRepository>()));
    gh.factory<_i785.SetQuickAccessOrder>(
        () => _i785.SetQuickAccessOrder(gh<_i487.AppSettingsRepository>()));
    gh.factory<_i636.SetZeroBasedEnabled>(
        () => _i636.SetZeroBasedEnabled(gh<_i487.AppSettingsRepository>()));
    gh.factory<_i494.ReportAiMessage>(
        () => _i494.ReportAiMessage(gh<_i826.AiReportRepository>()));
    gh.factory<_i456.DiscardCapturesBefore>(() =>
        _i456.DiscardCapturesBefore(gh<_i869.PendingCaptureRepository>()));
    gh.factory<_i371.DiscardPendingCapture>(() =>
        _i371.DiscardPendingCapture(gh<_i869.PendingCaptureRepository>()));
    gh.factory<_i725.PurgeDiscardedCaptures>(() =>
        _i725.PurgeDiscardedCaptures(gh<_i869.PendingCaptureRepository>()));
    gh.factory<_i917.RestorePendingCapture>(() =>
        _i917.RestorePendingCapture(gh<_i869.PendingCaptureRepository>()));
    gh.factory<_i179.WatchPendingCaptureCount>(() =>
        _i179.WatchPendingCaptureCount(gh<_i869.PendingCaptureRepository>()));
    gh.factory<_i593.WatchPendingCaptures>(
        () => _i593.WatchPendingCaptures(gh<_i869.PendingCaptureRepository>()));
    gh.factory<_i569.CreateGoalQuickAmount>(() =>
        _i569.CreateGoalQuickAmount(gh<_i34.GoalQuickAmountsRepository>()));
    gh.factory<_i1040.DeleteGoalQuickAmount>(() =>
        _i1040.DeleteGoalQuickAmount(gh<_i34.GoalQuickAmountsRepository>()));
    gh.factory<_i492.WatchGoalQuickAmounts>(() =>
        _i492.WatchGoalQuickAmounts(gh<_i34.GoalQuickAmountsRepository>()));
    gh.lazySingleton<_i932.DebtRepository>(() => _i454.DebtRepositoryImpl(
          gh<_i907.DebtsLocalDatasource>(),
          gh<_i1013.DebtBalanceCalculator>(),
          gh<_i474.CrashReporter>(),
        ));
    gh.lazySingleton<_i1023.BudgetRepository>(() => _i308.BudgetRepositoryImpl(
          gh<_i99.BudgetsLocalDatasource>(),
          gh<_i685.BudgetProgressCalculator>(),
          gh<_i529.ZeroBasedSummaryCalculator>(),
          gh<_i450.ProjectUpcomingOccurrences>(),
          gh<_i795.BudgetCategoryScopeResolver>(),
          gh<_i474.CrashReporter>(),
        ));
    gh.factory<_i265.GetScheduledPayments>(() => _i265.GetScheduledPayments(
          gh<_i680.ScheduledPaymentRepository>(),
          gh<_i450.ProjectUpcomingOccurrences>(),
        ));
    gh.factory<_i769.WatchPendingConfirmationInsights>(() =>
        _i769.WatchPendingConfirmationInsights(
            gh<_i551.GetPendingOccurrences>()));
    gh.lazySingleton<_i223.CaptureShortcutRepository>(() =>
        _i983.CaptureShortcutRepositoryImpl(
            gh<_i1003.CaptureShortcutChannelDatasource>()));
    gh.factory<_i348.ShouldOfferNotificationCapture>(
        () => _i348.ShouldOfferNotificationCapture(
              gh<_i416.NotificationCaptureRepository>(),
              gh<_i872.CaptureOfferRepository>(),
            ));
    gh.factory<_i929.UnifiedFiltersCubit>(
        () => _i929.UnifiedFiltersCubit(gh<_i121.WatchTags>()));
    gh.factory<_i175.EnsureNotificationPermission>(() =>
        _i175.EnsureNotificationPermission(gh<_i239.NotificationScheduler>()));
    gh.factory<_i105.InitializeNotifications>(
        () => _i105.InitializeNotifications(gh<_i239.NotificationScheduler>()));
    gh.factory<_i1052.OpenNotificationSystemSettings>(() =>
        _i1052.OpenNotificationSystemSettings(
            gh<_i239.NotificationScheduler>()));
    gh.factory<_i442.ReadNotificationPermission>(() =>
        _i442.ReadNotificationPermission(gh<_i239.NotificationScheduler>()));
    gh.factory<_i288.CancelScheduledPaymentReminder>(() =>
        _i288.CancelScheduledPaymentReminder(
            gh<_i239.NotificationScheduler>()));
    gh.lazySingleton<_i696.GoalRepository>(() => _i1066.GoalRepositoryImpl(
          gh<_i822.GoalsLocalDatasource>(),
          gh<_i903.GoalProgressCalculator>(),
          gh<_i754.GoalMilestoneTracker>(),
          gh<_i881.GoalProjectionCalculator>(),
          gh<_i72.GoalMomentumCalculator>(),
          gh<_i703.GoalCoherenceCalculator>(),
          gh<_i474.CrashReporter>(),
        ));
    gh.factory<_i369.AiHistoryCubit>(() => _i369.AiHistoryCubit(
          gh<_i1039.WatchAiConversations>(),
          gh<_i196.StartNewAiConversation>(),
          gh<_i11.ClearAiHistory>(),
          gh<_i562.ClearAllAiHistory>(),
        ));
    gh.factory<_i861.LinkScheduledPaymentToGoal>(
        () => _i861.LinkScheduledPaymentToGoal(
              gh<_i696.GoalRepository>(),
              gh<_i680.ScheduledPaymentRepository>(),
            ));
    gh.lazySingleton<_i654.TransactionRepository>(
        () => _i10.TransactionRepositoryImpl(
              gh<_i556.TransactionsLocalDatasource>(),
              gh<_i1008.TagsLocalDatasource>(),
              gh<_i696.GoalRepository>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.factory<_i1061.GetNoteSuggestions>(
        () => _i1061.GetNoteSuggestions(gh<_i509.NoteSuggestionsRepository>()));
    gh.factory<_i506.TagFilterCubit>(() => _i506.TagFilterCubit(
          gh<_i121.WatchTags>(),
          gh<_i281.CreateTag>(),
        ));
    gh.factory<_i103.AccrueInterest>(() => _i103.AccrueInterest(
          gh<_i932.DebtRepository>(),
          gh<_i255.DebtInterestCalculator>(),
        ));
    gh.factory<_i102.GetPendingUploadCount>(
        () => _i102.GetPendingUploadCount(gh<_i691.SyncStatusRepository>()));
    gh.factory<_i567.WatchSyncStatus>(
        () => _i567.WatchSyncStatus(gh<_i691.SyncStatusRepository>()));
    gh.factory<_i773.WatchSyncStatusDetails>(
        () => _i773.WatchSyncStatusDetails(gh<_i691.SyncStatusRepository>()));
    gh.factory<_i693.SeedDefaultCategories>(() => _i693.SeedDefaultCategories(
          gh<_i802.CategoryRepository>(),
          gh<_i487.AppSettingsRepository>(),
        ));
    gh.factory<_i723.NetWorthCubit>(
        () => _i723.NetWorthCubit(gh<_i1003.WatchNetWorthReport>()));
    gh.factory<_i185.ConfirmPendingCapture>(() => _i185.ConfirmPendingCapture(
          gh<_i869.PendingCaptureRepository>(),
          gh<_i91.LearnMerchantCategory>(),
        ));
    gh.factory<_i636.DeleteScheduledPayment>(() => _i636.DeleteScheduledPayment(
          gh<_i680.ScheduledPaymentRepository>(),
          gh<_i288.CancelScheduledPaymentReminder>(),
          gh<_i647.SyncScheduledPaymentReminders>(),
        ));
    gh.factory<_i99.CategoryFormCubit>(() => _i99.CategoryFormCubit(
          gh<_i885.CreateCategory>(),
          gh<_i275.UpdateCategory>(),
          gh<_i382.GetCategory>(),
          gh<_i87.GetCategoryDeletionImpact>(),
          gh<_i968.DeleteCategory>(),
          gh<_i928.SuggestSubcategoryIcon>(),
        ));
    gh.factory<_i923.CaptureBackgroundCubit>(() => _i923.CaptureBackgroundCubit(
          gh<_i804.GetCaptureBackgroundHealth>(),
          gh<_i248.IsNotificationCaptureSupported>(),
          gh<_i364.IsNotificationAccessGranted>(),
          gh<_i464.GetIssuerApps>(),
          gh<_i256.SnoozeCaptureBackgroundAlert>(),
          gh<_i1068.RequestBatteryOptimizationExemption>(),
          gh<_i1033.OpenCaptureAutostartSettings>(),
          gh<_i283.MarkCaptureConfigured>(),
          gh<_i536.WatchIncomingCaptures>(),
        ));
    gh.lazySingleton<_i418.BackupRepository>(
        () => _i393.BackupRepositoryImpl(gh<_i716.BackupJsonDatasource>()));
    gh.lazySingleton<_i913.AuthRepository>(() => _i13.AuthRepositoryImpl(
          gh<_i235.GoogleAuthDatasource>(),
          gh<_i22.AppleAuthDatasource>(),
          gh<_i835.LocalDataSummaryDatasource>(),
          gh<_i173.LocalDataWipeDatasource>(),
          gh<_i967.DataOwnershipClaimer>(),
          gh<_i959.LocalDataConflictDatasource>(),
          gh<_i464.EverSignedInDatasource>(),
          gh<_i454.SupabaseClient>(),
          gh<_i433.PowerSyncDatabase>(),
          gh<_i872.PowerSyncConnector>(),
        ));
    gh.factory<_i661.CaptureIssuersCubit>(() => _i661.CaptureIssuersCubit(
          gh<_i464.GetIssuerApps>(),
          gh<_i364.IsNotificationAccessGranted>(),
          gh<_i293.SetIssuerListening>(),
          gh<_i288.TurnOffAllIssuerListening>(),
          gh<_i283.MarkCaptureConfigured>(),
        ));
    gh.factory<_i783.ExportAccountsCategoriesCsv>(
        () => _i783.ExportAccountsCategoriesCsv(gh<_i742.ExportRepository>()));
    gh.factory<_i527.ExportTransactionsCsv>(
        () => _i527.ExportTransactionsCsv(gh<_i742.ExportRepository>()));
    gh.factory<_i480.ZipExportFiles>(
        () => _i480.ZipExportFiles(gh<_i742.ExportRepository>()));
    gh.factory<_i141.ParentCategoryPickerCubit>(
        () => _i141.ParentCategoryPickerCubit(
              gh<_i172.WatchParentCandidates>(),
              gh<_i722.WatchCategories>(),
            ));
    gh.factory<_i367.UndoImportBatch>(
        () => _i367.UndoImportBatch(gh<_i108.ImportBatchRepository>()));
    gh.factory<_i813.WatchImportBatches>(
        () => _i813.WatchImportBatches(gh<_i108.ImportBatchRepository>()));
    gh.lazySingleton<_i1.LegalDocumentsRepository>(
        () => _i724.LegalDocumentsRepositoryImpl(
              gh<_i53.LegalManifestRemoteDatasource>(),
              gh<_i1055.LegalDocumentsCacheDatasource>(),
              gh<_i95.AppSettingsLocalDatasource>(),
            ));
    gh.factory<_i434.WatchHomeAiInsight>(() => _i434.WatchHomeAiInsight(
          gh<_i654.TransactionRepository>(),
          gh<_i504.HomeInsightEventRepository>(),
        ));
    gh.factory<_i1034.ConfirmScheduledOccurrence>(
        () => _i1034.ConfirmScheduledOccurrence(
              gh<_i680.ScheduledPaymentRepository>(),
              gh<_i647.SyncScheduledPaymentReminders>(),
            ));
    gh.factory<_i242.CreateScheduledPayment>(() => _i242.CreateScheduledPayment(
          gh<_i680.ScheduledPaymentRepository>(),
          gh<_i647.SyncScheduledPaymentReminders>(),
        ));
    gh.factory<_i747.GenerateDueScheduledPayments>(
        () => _i747.GenerateDueScheduledPayments(
              gh<_i680.ScheduledPaymentRepository>(),
              gh<_i647.SyncScheduledPaymentReminders>(),
            ));
    gh.factory<_i97.SkipScheduledOccurrence>(() => _i97.SkipScheduledOccurrence(
          gh<_i680.ScheduledPaymentRepository>(),
          gh<_i647.SyncScheduledPaymentReminders>(),
        ));
    gh.factory<_i1009.SnoozeScheduledOccurrence>(
        () => _i1009.SnoozeScheduledOccurrence(
              gh<_i680.ScheduledPaymentRepository>(),
              gh<_i647.SyncScheduledPaymentReminders>(),
            ));
    gh.factory<_i964.UndoSkipScheduledOccurrence>(
        () => _i964.UndoSkipScheduledOccurrence(
              gh<_i680.ScheduledPaymentRepository>(),
              gh<_i647.SyncScheduledPaymentReminders>(),
            ));
    gh.factory<_i319.UndoSnoozeScheduledOccurrence>(
        () => _i319.UndoSnoozeScheduledOccurrence(
              gh<_i680.ScheduledPaymentRepository>(),
              gh<_i647.SyncScheduledPaymentReminders>(),
            ));
    gh.factory<_i843.UpdateScheduledPayment>(() => _i843.UpdateScheduledPayment(
          gh<_i680.ScheduledPaymentRepository>(),
          gh<_i647.SyncScheduledPaymentReminders>(),
        ));
    gh.factory<_i1061.GetLinkableScheduledPayments>(() =>
        _i1061.GetLinkableScheduledPayments(
            gh<_i470.GetLinkableScheduledPayments>()));
    gh.lazySingleton<_i1067.AccountRepository>(
        () => _i304.AccountRepositoryImpl(
              gh<_i533.AccountsLocalDatasource>(),
              gh<_i612.AccountNumberLocalDatasource>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.factory<_i1054.CancelBudgetAdjustment>(
        () => _i1054.CancelBudgetAdjustment(gh<_i1023.BudgetRepository>()));
    gh.factory<_i1008.CloseBudget>(
        () => _i1008.CloseBudget(gh<_i1023.BudgetRepository>()));
    gh.factory<_i33.CountActiveBudgets>(
        () => _i33.CountActiveBudgets(gh<_i1023.BudgetRepository>()));
    gh.factory<_i210.DeleteBudget>(
        () => _i210.DeleteBudget(gh<_i1023.BudgetRepository>()));
    gh.factory<_i674.GetActiveBudgets>(
        () => _i674.GetActiveBudgets(gh<_i1023.BudgetRepository>()));
    gh.factory<_i829.GetArchivedBudgets>(
        () => _i829.GetArchivedBudgets(gh<_i1023.BudgetRepository>()));
    gh.factory<_i871.GetBudgetById>(
        () => _i871.GetBudgetById(gh<_i1023.BudgetRepository>()));
    gh.factory<_i625.GetBudgetPeriodWindowAt>(
        () => _i625.GetBudgetPeriodWindowAt(gh<_i1023.BudgetRepository>()));
    gh.factory<_i641.GetPendingBudgetAdjustment>(
        () => _i641.GetPendingBudgetAdjustment(gh<_i1023.BudgetRepository>()));
    gh.factory<_i458.GetZeroBasedSummary>(
        () => _i458.GetZeroBasedSummary(gh<_i1023.BudgetRepository>()));
    gh.factory<_i405.ReactivateBudget>(
        () => _i405.ReactivateBudget(gh<_i1023.BudgetRepository>()));
    gh.factory<_i613.ReconcileBudgetScopes>(
        () => _i613.ReconcileBudgetScopes(gh<_i1023.BudgetRepository>()));
    gh.factory<_i919.ScheduleBudgetAdjustment>(
        () => _i919.ScheduleBudgetAdjustment(gh<_i1023.BudgetRepository>()));
    gh.factory<_i857.UpdateBudget>(
        () => _i857.UpdateBudget(gh<_i1023.BudgetRepository>()));
    gh.factory<_i990.UpdateBudgetAdjustment>(
        () => _i990.UpdateBudgetAdjustment(gh<_i1023.BudgetRepository>()));
    gh.factory<_i139.WatchGlobalMonthlyBudgetProgress>(() =>
        _i139.WatchGlobalMonthlyBudgetProgress(gh<_i1023.BudgetRepository>()));
    gh.factory<_i738.WatchHasAnyBudget>(
        () => _i738.WatchHasAnyBudget(gh<_i1023.BudgetRepository>()));
    gh.factory<_i939.CloseDebt>(
        () => _i939.CloseDebt(gh<_i932.DebtRepository>()));
    gh.factory<_i247.CreateDebt>(
        () => _i247.CreateDebt(gh<_i932.DebtRepository>()));
    gh.factory<_i293.CreateDebtWithLinkedMovement>(
        () => _i293.CreateDebtWithLinkedMovement(gh<_i932.DebtRepository>()));
    gh.factory<_i398.CreateDebtWithOpeningMovement>(
        () => _i398.CreateDebtWithOpeningMovement(gh<_i932.DebtRepository>()));
    gh.factory<_i644.DeleteDebt>(
        () => _i644.DeleteDebt(gh<_i932.DebtRepository>()));
    gh.factory<_i789.DeleteDebtEntry>(
        () => _i789.DeleteDebtEntry(gh<_i932.DebtRepository>()));
    gh.factory<_i980.LinkTransactionToDebt>(
        () => _i980.LinkTransactionToDebt(gh<_i932.DebtRepository>()));
    gh.factory<_i135.RegisterDebtCashEvent>(
        () => _i135.RegisterDebtCashEvent(gh<_i932.DebtRepository>()));
    gh.factory<_i62.RegisterDebtLedgerEvent>(
        () => _i62.RegisterDebtLedgerEvent(gh<_i932.DebtRepository>()));
    gh.factory<_i108.RestoreDebt>(
        () => _i108.RestoreDebt(gh<_i932.DebtRepository>()));
    gh.factory<_i779.UpdateDebt>(
        () => _i779.UpdateDebt(gh<_i932.DebtRepository>()));
    gh.factory<_i309.UpdateDebtBalance>(
        () => _i309.UpdateDebtBalance(gh<_i932.DebtRepository>()));
    gh.factory<_i316.UpdateDebtEntry>(
        () => _i316.UpdateDebtEntry(gh<_i932.DebtRepository>()));
    gh.factory<_i425.UpdateInitialMovement>(
        () => _i425.UpdateInitialMovement(gh<_i932.DebtRepository>()));
    gh.factory<_i1003.WatchDebtDetail>(
        () => _i1003.WatchDebtDetail(gh<_i932.DebtRepository>()));
    gh.factory<_i42.WatchDebts>(
        () => _i42.WatchDebts(gh<_i932.DebtRepository>()));
    gh.factory<_i385.ConfirmationSheetCubit>(() => _i385.ConfirmationSheetCubit(
          gh<_i1034.ConfirmScheduledOccurrence>(),
          gh<_i97.SkipScheduledOccurrence>(),
          gh<_i1009.SnoozeScheduledOccurrence>(),
        ));
    gh.factory<_i414.GuidedReviewCubit>(() => _i414.GuidedReviewCubit(
          gh<_i1034.ConfirmScheduledOccurrence>(),
          gh<_i97.SkipScheduledOccurrence>(),
          gh<_i1009.SnoozeScheduledOccurrence>(),
        ));
    gh.factory<_i966.CashflowCubit>(
        () => _i966.CashflowCubit(gh<_i137.WatchCashflowReport>()));
    gh.factory<_i420.DebtEntryEditCubit>(() => _i420.DebtEntryEditCubit(
          gh<_i316.UpdateDebtEntry>(),
          gh<_i789.DeleteDebtEntry>(),
        ));
    gh.factory<_i1024.CapturePermissionCubit>(
        () => _i1024.CapturePermissionCubit(
              gh<_i364.IsNotificationAccessGranted>(),
              gh<_i547.OpenNotificationAccessSettings>(),
            ));
    gh.lazySingleton<_i526.AiRepository>(() => _i181.AiRepositoryImpl(
          gh<_i636.AiRemoteDatasource>(),
          gh<_i474.CrashReporter>(),
          gh<_i487.AppSettingsRepository>(),
        ));
    gh.factory<_i589.DismissHomeInsight>(
        () => _i589.DismissHomeInsight(gh<_i504.HomeInsightEventRepository>()));
    gh.factory<_i332.RecordHomeInsightShown>(() =>
        _i332.RecordHomeInsightShown(gh<_i504.HomeInsightEventRepository>()));
    gh.factory<_i325.ExportCubit>(() => _i325.ExportCubit(
          gh<_i527.ExportTransactionsCsv>(),
          gh<_i783.ExportAccountsCategoriesCsv>(),
          gh<_i480.ZipExportFiles>(),
        ));
    gh.factory<_i504.SnoozeSheetCubit>(
        () => _i504.SnoozeSheetCubit(gh<_i1009.SnoozeScheduledOccurrence>()));
    gh.factory<_i154.CancelAccountConflict>(
        () => _i154.CancelAccountConflict(gh<_i913.AuthRepository>()));
    gh.factory<_i498.DeleteAccount>(
        () => _i498.DeleteAccount(gh<_i913.AuthRepository>()));
    gh.factory<_i186.GetDeleteAccountScope>(
        () => _i186.GetDeleteAccountScope(gh<_i913.AuthRepository>()));
    gh.factory<_i916.MergeLocalData>(
        () => _i916.MergeLocalData(gh<_i913.AuthRepository>()));
    gh.factory<_i8.ResolveAccountConflict>(
        () => _i8.ResolveAccountConflict(gh<_i913.AuthRepository>()));
    gh.factory<_i888.SignInWithApple>(
        () => _i888.SignInWithApple(gh<_i913.AuthRepository>()));
    gh.factory<_i1044.SignInWithGoogle>(
        () => _i1044.SignInWithGoogle(gh<_i913.AuthRepository>()));
    gh.factory<_i1066.SignOut>(
        () => _i1066.SignOut(gh<_i913.AuthRepository>()));
    gh.factory<_i713.WaitForFirstSyncBeforeSeeding>(
        () => _i713.WaitForFirstSyncBeforeSeeding(gh<_i913.AuthRepository>()));
    gh.factory<_i716.WatchAuthSession>(
        () => _i716.WatchAuthSession(gh<_i913.AuthRepository>()));
    gh.factory<_i537.WipeLocalData>(
        () => _i537.WipeLocalData(gh<_i913.AuthRepository>()));
    gh.factory<_i781.HasSeenTutorial>(
        () => _i781.HasSeenTutorial(gh<_i747.TutorialsRepository>()));
    gh.factory<_i353.MarkTutorialSeen>(
        () => _i353.MarkTutorialSeen(gh<_i747.TutorialsRepository>()));
    gh.factory<_i970.ResetTutorials>(
        () => _i970.ResetTutorials(gh<_i747.TutorialsRepository>()));
    gh.factory<_i134.SetTutorialsEnabled>(
        () => _i134.SetTutorialsEnabled(gh<_i747.TutorialsRepository>()));
    gh.factory<_i895.WatchHelpEnabled>(
        () => _i895.WatchHelpEnabled(gh<_i747.TutorialsRepository>()));
    gh.factory<_i436.UpdateGoal>(() => _i436.UpdateGoal(
          gh<_i696.GoalRepository>(),
          gh<_i1067.AccountRepository>(),
        ));
    gh.factory<_i426.WatchMonthTransactions>(
        () => _i426.WatchMonthTransactions(gh<_i654.TransactionRepository>()));
    gh.factory<_i188.WatchRecentTransactions>(
        () => _i188.WatchRecentTransactions(gh<_i654.TransactionRepository>()));
    gh.factory<_i990.CreateTransaction>(
        () => _i990.CreateTransaction(gh<_i654.TransactionRepository>()));
    gh.factory<_i612.DeleteTransaction>(
        () => _i612.DeleteTransaction(gh<_i654.TransactionRepository>()));
    gh.factory<_i296.HasAnyTransaction>(
        () => _i296.HasAnyTransaction(gh<_i654.TransactionRepository>()));
    gh.factory<_i177.RestoreTransaction>(
        () => _i177.RestoreTransaction(gh<_i654.TransactionRepository>()));
    gh.factory<_i460.SetTransactionTags>(
        () => _i460.SetTransactionTags(gh<_i654.TransactionRepository>()));
    gh.factory<_i885.UpdateTransaction>(
        () => _i885.UpdateTransaction(gh<_i654.TransactionRepository>()));
    gh.factory<_i276.WatchTransactionDetail>(
        () => _i276.WatchTransactionDetail(gh<_i654.TransactionRepository>()));
    gh.factory<_i832.WatchTransactions>(
        () => _i832.WatchTransactions(gh<_i654.TransactionRepository>()));
    gh.factory<_i793.PendingOccurrencesCubit>(
        () => _i793.PendingOccurrencesCubit(
              gh<_i551.GetPendingOccurrences>(),
              gh<_i964.UndoSkipScheduledOccurrence>(),
              gh<_i319.UndoSnoozeScheduledOccurrence>(),
            ));
    gh.factory<_i136.AiReportCubit>(() => _i136.AiReportCubit(
          gh<_i494.ReportAiMessage>(),
          gh<_i1026.AiClientContextProvider>(),
        ));
    gh.factory<_i957.WatchUpcomingChargeInsights>(
        () => _i957.WatchUpcomingChargeInsights(
              gh<_i265.GetScheduledPayments>(),
              gh<_i450.ProjectUpcomingOccurrences>(),
            ));
    gh.factory<_i695.ArchiveGoal>(
        () => _i695.ArchiveGoal(gh<_i696.GoalRepository>()));
    gh.factory<_i1023.ContributeToGoal>(
        () => _i1023.ContributeToGoal(gh<_i696.GoalRepository>()));
    gh.factory<_i333.DeleteGoal>(
        () => _i333.DeleteGoal(gh<_i696.GoalRepository>()));
    gh.factory<_i333.PurgeGoal>(
        () => _i333.PurgeGoal(gh<_i696.GoalRepository>()));
    gh.factory<_i34.GetGoalMovementAccounts>(
        () => _i34.GetGoalMovementAccounts(gh<_i696.GoalRepository>()));
    gh.factory<_i933.LinkTransactionToGoal>(
        () => _i933.LinkTransactionToGoal(gh<_i696.GoalRepository>()));
    gh.factory<_i525.RemoveGoalMovement>(
        () => _i525.RemoveGoalMovement(gh<_i696.GoalRepository>()));
    gh.factory<_i800.RestoreGoal>(
        () => _i800.RestoreGoal(gh<_i696.GoalRepository>()));
    gh.factory<_i14.UnarchiveGoal>(
        () => _i14.UnarchiveGoal(gh<_i696.GoalRepository>()));
    gh.factory<_i1000.UpdateGoalMovement>(
        () => _i1000.UpdateGoalMovement(gh<_i696.GoalRepository>()));
    gh.factory<_i711.WatchArchivedGoals>(
        () => _i711.WatchArchivedGoals(gh<_i696.GoalRepository>()));
    gh.factory<_i678.WatchGoalDetail>(
        () => _i678.WatchGoalDetail(gh<_i696.GoalRepository>()));
    gh.factory<_i529.WatchGoals>(
        () => _i529.WatchGoals(gh<_i696.GoalRepository>()));
    gh.factory<_i1047.WithdrawFromGoal>(
        () => _i1047.WithdrawFromGoal(gh<_i696.GoalRepository>()));
    gh.factory<_i446.SignOutSheetCubit>(
        () => _i446.SignOutSheetCubit(gh<_i102.GetPendingUploadCount>()));
    gh.factory<_i954.IngestParsedCaptures>(() => _i954.IngestParsedCaptures(
          gh<_i869.PendingCaptureRepository>(),
          gh<_i824.IssuerSettingsRepository>(),
          gh<_i167.SuggestAccountForCapture>(),
          gh<_i1025.SuggestCategoryForMerchant>(),
        ));
    gh.factory<_i696.SyncStatusCubit>(() => _i696.SyncStatusCubit(
          gh<_i773.WatchSyncStatusDetails>(),
          gh<_i239.WatchQuarantinedOperations>(),
          gh<_i883.RetryAllQuarantinedOperations>(),
          gh<_i215.RetryQuarantinedOperation>(),
          gh<_i427.DiscardQuarantinedOperation>(),
          gh<_i192.DiscardAllQuarantinedOperations>(),
        ));
    gh.factory<_i522.CompleteOnboarding>(
        () => _i522.CompleteOnboarding(gh<_i528.SetOnboardingCompleted>()));
    gh.factory<_i875.GoalLinkCubit>(
        () => _i875.GoalLinkCubit(gh<_i933.LinkTransactionToGoal>()));
    gh.factory<_i717.ImportBatchesCubit>(() => _i717.ImportBatchesCubit(
          gh<_i813.WatchImportBatches>(),
          gh<_i367.UndoImportBatch>(),
        ));
    gh.factory<_i587.AiConsentCubit>(() => _i587.AiConsentCubit(
          gh<_i182.GetAppSettings>(),
          gh<_i1053.MarkAiConsentAccepted>(),
        ));
    gh.factory<_i465.ImportFlowCubit>(() => _i465.ImportFlowCubit(
          gh<_i894.ParseCsvHeaders>(),
          gh<_i505.AutodetectColumnMapping>(),
          gh<_i542.GetMappingTemplates>(),
          gh<_i917.PreviewImport>(),
          gh<_i601.ConfirmImport>(),
          gh<_i200.SaveMappingTemplate>(),
          gh<_i788.GetExistingAccountsForImport>(),
          gh<_i444.GetExistingRootCategoriesForImport>(),
          gh<_i812.GetExistingSubcategoriesForImport>(),
          gh<_i166.GetExistingTagsForImport>(),
        ));
    gh.factory<_i526.CreateBudget>(() => _i526.CreateBudget(
          gh<_i1023.BudgetRepository>(),
          gh<_i643.SetFeaturedBudget>(),
        ));
    gh.factory<_i143.GoalMovementDetailCubit>(
        () => _i143.GoalMovementDetailCubit(
              gh<_i34.GetGoalMovementAccounts>(),
              gh<_i525.RemoveGoalMovement>(),
              gh<_i612.DeleteTransaction>(),
            ));
    gh.factory<_i722.ImportExportHubCubit>(() => _i722.ImportExportHubCubit(
          gh<_i925.GetLastBackupSavedAt>(),
          gh<_i813.WatchImportBatches>(),
          gh<_i296.HasAnyTransaction>(),
        ));
    gh.factory<_i270.AppSettingsCubit>(() => _i270.AppSettingsCubit(
          gh<_i182.GetAppSettings>(),
          gh<_i636.SetZeroBasedEnabled>(),
          gh<_i674.GetActiveBudgets>(),
          gh<_i643.SetFeaturedBudget>(),
          gh<_i594.ClearFeaturedBudget>(),
          gh<_i895.WatchHelpEnabled>(),
          gh<_i134.SetTutorialsEnabled>(),
          gh<_i785.SetQuickAccessOrder>(),
          gh<_i117.SetAiNotesAccessEnabled>(),
          gh<_i377.ClearAiConsent>(),
          gh<_i553.GetCloudTranscriptionConsent>(),
          gh<_i615.SetCloudTranscriptionConsent>(),
        ));
    gh.factory<_i633.WipeLocalDataAfterDeletion>(
        () => _i633.WipeLocalDataAfterDeletion(
              gh<_i537.WipeLocalData>(),
              gh<_i693.SeedDefaultCategories>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.factory<_i461.GetInitialCaptureShortcut>(() =>
        _i461.GetInitialCaptureShortcut(gh<_i223.CaptureShortcutRepository>()));
    gh.factory<_i871.WatchCaptureShortcuts>(() =>
        _i871.WatchCaptureShortcuts(gh<_i223.CaptureShortcutRepository>()));
    gh.factory<_i774.TransactionDetailCubit>(() => _i774.TransactionDetailCubit(
          gh<_i276.WatchTransactionDetail>(),
          gh<_i612.DeleteTransaction>(),
        ));
    gh.factory<_i241.WatchFeaturedBudgetProgress>(
        () => _i241.WatchFeaturedBudgetProgress(
              gh<_i1023.BudgetRepository>(),
              gh<_i487.AppSettingsRepository>(),
            ));
    gh.factory<_i733.NotificationSettingsCubit>(
        () => _i733.NotificationSettingsCubit(
              gh<_i308.ReadNotificationPreferences>(),
              gh<_i860.SetNotificationKindEnabled>(),
              gh<_i647.SyncScheduledPaymentReminders>(),
              gh<_i442.ReadNotificationPermission>(),
              gh<_i1052.OpenNotificationSystemSettings>(),
            ));
    gh.factory<_i489.MergeCubit>(
        () => _i489.MergeCubit(gh<_i916.MergeLocalData>()));
    gh.factory<_i95.CaptureStatusCubit>(() => _i95.CaptureStatusCubit(
          gh<_i248.IsNotificationCaptureSupported>(),
          gh<_i364.IsNotificationAccessGranted>(),
          gh<_i464.GetIssuerApps>(),
          gh<_i288.TurnOffAllIssuerListening>(),
        ));
    gh.factory<_i97.CreateGoal>(() => _i97.CreateGoal(
          gh<_i696.GoalRepository>(),
          gh<_i1067.AccountRepository>(),
          gh<_i569.CreateGoalQuickAmount>(),
        ));
    gh.factory<_i635.ArchivedBudgetsCubit>(() => _i635.ArchivedBudgetsCubit(
          gh<_i829.GetArchivedBudgets>(),
          gh<_i405.ReactivateBudget>(),
        ));
    gh.factory<_i1017.CreateGoalRecurringContribution>(
        () => _i1017.CreateGoalRecurringContribution(
              gh<_i696.GoalRepository>(),
              gh<_i242.CreateScheduledPayment>(),
            ));
    gh.lazySingleton<_i364.ReportsShellCubit>(
        () => _i364.ReportsShellCubit(gh<_i773.WatchSyncStatusDetails>()));
    gh.factory<_i170.DebtUpdateBalanceCubit>(
        () => _i170.DebtUpdateBalanceCubit(gh<_i309.UpdateDebtBalance>()));
    gh.factory<_i101.FirstLaunchOfflineCubit>(
        () => _i101.FirstLaunchOfflineCubit(
              gh<_i693.SeedDefaultCategories>(),
              gh<_i1.LegalDocumentsRepository>(),
            ));
    gh.factory<_i271.LoginCubit>(() => _i271.LoginCubit(
          gh<_i1044.SignInWithGoogle>(),
          gh<_i888.SignInWithApple>(),
          gh<_i8.ResolveAccountConflict>(),
          gh<_i154.CancelAccountConflict>(),
        ));
    gh.factory<_i843.ZeroBasedSummaryCubit>(
        () => _i843.ZeroBasedSummaryCubit(gh<_i458.GetZeroBasedSummary>()));
    gh.factory<_i140.DeleteAccountCubit>(() => _i140.DeleteAccountCubit(
          gh<_i498.DeleteAccount>(),
          gh<_i633.WipeLocalDataAfterDeletion>(),
          gh<_i186.GetDeleteAccountScope>(),
        ));
    gh.factory<_i699.CheckAiAccess>(
        () => _i699.CheckAiAccess(gh<_i526.AiRepository>()));
    gh.factory<_i598.SendAiTurn>(
        () => _i598.SendAiTurn(gh<_i526.AiRepository>()));
    gh.factory<_i29.GoalsListCubit>(
        () => _i29.GoalsListCubit(gh<_i529.WatchGoals>()));
    gh.factory<_i1051.WatchGoalMilestoneInsights>(
        () => _i1051.WatchGoalMilestoneInsights(gh<_i529.WatchGoals>()));
    gh.factory<_i428.DebtDetailCubit>(() => _i428.DebtDetailCubit(
          gh<_i1003.WatchDebtDetail>(),
          gh<_i255.DebtInterestCalculator>(),
          gh<_i939.CloseDebt>(),
          gh<_i644.DeleteDebt>(),
          gh<_i103.AccrueInterest>(),
          gh<_i789.DeleteDebtEntry>(),
        ));
    gh.factory<_i244.BudgetsListCubit>(() => _i244.BudgetsListCubit(
          gh<_i674.GetActiveBudgets>(),
          gh<_i613.ReconcileBudgetScopes>(),
          gh<_i241.WatchFeaturedBudgetProgress>(),
        ));
    gh.factory<_i152.ShouldShowOnboarding>(() => _i152.ShouldShowOnboarding(
          gh<_i487.AppSettingsRepository>(),
          gh<_i1067.AccountRepository>(),
        ));
    gh.lazySingleton<_i836.AcceptLegalDocuments>(
        () => _i836.AcceptLegalDocuments(gh<_i1.LegalDocumentsRepository>()));
    gh.lazySingleton<_i888.GetLegalManifest>(
        () => _i888.GetLegalManifest(gh<_i1.LegalDocumentsRepository>()));
    gh.lazySingleton<_i223.ResolveLegalDocument>(
        () => _i223.ResolveLegalDocument(gh<_i1.LegalDocumentsRepository>()));
    gh.factory<_i827.BudgetDetailCubit>(() => _i827.BudgetDetailCubit(
          gh<_i871.GetBudgetById>(),
          gh<_i559.GetBudgetProgress>(),
          gh<_i1008.CloseBudget>(),
          gh<_i210.DeleteBudget>(),
          gh<_i177.RestoreTransaction>(),
          gh<_i641.GetPendingBudgetAdjustment>(),
          gh<_i919.ScheduleBudgetAdjustment>(),
          gh<_i990.UpdateBudgetAdjustment>(),
          gh<_i1054.CancelBudgetAdjustment>(),
        ));
    gh.factory<_i237.CreateFullBackup>(
        () => _i237.CreateFullBackup(gh<_i418.BackupRepository>()));
    gh.factory<_i639.ParseBackupHeader>(
        () => _i639.ParseBackupHeader(gh<_i418.BackupRepository>()));
    gh.factory<_i79.ArchiveAccount>(
        () => _i79.ArchiveAccount(gh<_i1067.AccountRepository>()));
    gh.factory<_i703.CreateAccount>(
        () => _i703.CreateAccount(gh<_i1067.AccountRepository>()));
    gh.factory<_i574.DeleteAccount>(
        () => _i574.DeleteAccount(gh<_i1067.AccountRepository>()));
    gh.factory<_i807.GetAccountDeletionImpact>(
        () => _i807.GetAccountDeletionImpact(gh<_i1067.AccountRepository>()));
    gh.factory<_i306.GetAccountNumber>(
        () => _i306.GetAccountNumber(gh<_i1067.AccountRepository>()));
    gh.factory<_i1062.HasAnyActiveAccount>(
        () => _i1062.HasAnyActiveAccount(gh<_i1067.AccountRepository>()));
    gh.factory<_i787.ReorderAccounts>(
        () => _i787.ReorderAccounts(gh<_i1067.AccountRepository>()));
    gh.factory<_i574.SetCardBalancePrimary>(
        () => _i574.SetCardBalancePrimary(gh<_i1067.AccountRepository>()));
    gh.factory<_i536.UnarchiveAccount>(
        () => _i536.UnarchiveAccount(gh<_i1067.AccountRepository>()));
    gh.factory<_i724.UpdateAccount>(
        () => _i724.UpdateAccount(gh<_i1067.AccountRepository>()));
    gh.factory<_i325.WatchAccountDetail>(
        () => _i325.WatchAccountDetail(gh<_i1067.AccountRepository>()));
    gh.factory<_i837.WatchAccounts>(
        () => _i837.WatchAccounts(gh<_i1067.AccountRepository>()));
    gh.factory<_i902.WatchAccountsOverview>(
        () => _i902.WatchAccountsOverview(gh<_i1067.AccountRepository>()));
    gh.factory<_i739.WatchActiveAccountsCount>(
        () => _i739.WatchActiveAccountsCount(gh<_i1067.AccountRepository>()));
    gh.factory<_i545.WatchArchivedAccounts>(
        () => _i545.WatchArchivedAccounts(gh<_i1067.AccountRepository>()));
    gh.factory<_i724.TransactionFormCubit>(() => _i724.TransactionFormCubit(
          gh<_i990.CreateTransaction>(),
          gh<_i885.UpdateTransaction>(),
          gh<_i276.WatchTransactionDetail>(),
          gh<_i604.GetTransactionEditImpact>(),
          gh<_i460.SetTransactionTags>(),
          gh<_i837.WatchAccounts>(),
          gh<_i185.ConfirmPendingCapture>(),
          gh<_i382.GetCategory>(),
        ));
    gh.factory<_i511.EditGoalMovementCubit>(
        () => _i511.EditGoalMovementCubit(gh<_i1000.UpdateGoalMovement>()));
    gh.factory<_i479.WatchBudgetPeriodOptions>(
        () => _i479.WatchBudgetPeriodOptions(gh<_i674.GetActiveBudgets>()));
    gh.factory<_i11.ScheduledPaymentDetailCubit>(
        () => _i11.ScheduledPaymentDetailCubit(
              gh<_i470.GetScheduledPaymentDetail>(),
              gh<_i49.GetScheduledPaymentHistory>(),
              gh<_i636.DeleteScheduledPayment>(),
              gh<_i319.UndoSnoozeScheduledOccurrence>(),
              gh<_i177.RestoreTransaction>(),
              gh<_i325.AdvanceScheduledOccurrence>(),
              gh<_i898.DiscardUnconfirmedAdvanceOccurrence>(),
              gh<_i964.UndoSkipScheduledOccurrence>(),
              gh<_i97.SkipScheduledOccurrence>(),
            ));
    gh.factory<_i597.GoalRecurringContributionCubit>(
        () => _i597.GoalRecurringContributionCubit(
              gh<_i837.WatchAccounts>(),
              gh<_i1017.CreateGoalRecurringContribution>(),
              gh<_i861.LinkScheduledPaymentToGoal>(),
              gh<_i1061.GetLinkableScheduledPayments>(),
            ));
    gh.lazySingleton<_i9.OnboardingFlowCubit>(
        () => _i9.OnboardingFlowCubit(gh<_i522.CompleteOnboarding>()));
    gh.lazySingleton<_i706.LegalReacceptanceCubit>(
        () => _i706.LegalReacceptanceCubit(
              gh<_i888.GetLegalManifest>(),
              gh<_i1.LegalDocumentsRepository>(),
              gh<_i961.ShouldShowReacceptance>(),
              gh<_i1013.GetChangedLegalDocuments>(),
              gh<_i223.ResolveLegalDocument>(),
              gh<_i836.AcceptLegalDocuments>(),
            ));
    gh.factory<_i829.TutorialGateCubit>(() => _i829.TutorialGateCubit(
          gh<_i781.HasSeenTutorial>(),
          gh<_i895.WatchHelpEnabled>(),
          gh<_i773.TutorialNavigationGuard>(),
        ));
    gh.factory<_i788.GetBudgetPeriodAt>(
        () => _i788.GetBudgetPeriodAt(gh<_i625.GetBudgetPeriodWindowAt>()));
    gh.factory<_i458.ScheduledPaymentsListCubit>(
        () => _i458.ScheduledPaymentsListCubit(
              gh<_i265.GetScheduledPayments>(),
              gh<_i747.GenerateDueScheduledPayments>(),
              gh<_i274.GetFinishedScheduledPayments>(),
            ));
    gh.factory<_i675.SignOutWithLocalDataChoice>(
        () => _i675.SignOutWithLocalDataChoice(
              gh<_i1066.SignOut>(),
              gh<_i537.WipeLocalData>(),
              gh<_i693.SeedDefaultCategories>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.factory<_i722.AccountFilterCubit>(
        () => _i722.AccountFilterCubit(gh<_i837.WatchAccounts>()));
    gh.factory<_i930.DrainAndIngestCaptures>(() => _i930.DrainAndIngestCaptures(
          gh<_i117.DrainNativeCaptures>(),
          gh<_i954.IngestParsedCaptures>(),
        ));
    gh.factory<_i916.DebtLinkCubit>(
        () => _i916.DebtLinkCubit(gh<_i980.LinkTransactionToDebt>()));
    gh.factory<_i701.GoalDetailCubit>(() => _i701.GoalDetailCubit(
          gh<_i678.WatchGoalDetail>(),
          gh<_i695.ArchiveGoal>(),
          gh<_i14.UnarchiveGoal>(),
          gh<_i333.DeleteGoal>(),
          gh<_i1023.ContributeToGoal>(),
          gh<_i492.WatchGoalQuickAmounts>(),
          gh<_i569.CreateGoalQuickAmount>(),
          gh<_i1040.DeleteGoalQuickAmount>(),
        ));
    gh.factory<_i253.GoalFormCubit>(() => _i253.GoalFormCubit(
          gh<_i97.CreateGoal>(),
          gh<_i436.UpdateGoal>(),
          gh<_i333.DeleteGoal>(),
          gh<_i678.WatchGoalDetail>(),
          gh<_i837.WatchAccounts>(),
        ));
    gh.factory<_i481.DebtsListCubit>(() => _i481.DebtsListCubit(
          gh<_i42.WatchDebts>(),
          gh<_i103.AccrueInterest>(),
        ));
    gh.factory<_i958.ArchivedAccountsCubit>(() => _i958.ArchivedAccountsCubit(
          gh<_i545.WatchArchivedAccounts>(),
          gh<_i536.UnarchiveAccount>(),
        ));
    gh.factory<_i230.AdjustAccountBalance>(() => _i230.AdjustAccountBalance(
          gh<_i990.CreateTransaction>(),
          gh<_i724.UpdateAccount>(),
        ));
    gh.factory<_i1070.AccountFormCubit>(() => _i1070.AccountFormCubit(
          gh<_i703.CreateAccount>(),
          gh<_i724.UpdateAccount>(),
          gh<_i325.WatchAccountDetail>(),
          gh<_i306.GetAccountNumber>(),
          gh<_i731.MoneyFormatter>(),
        ));
    gh.factory<_i782.VoiceCaptureCubit>(() => _i782.VoiceCaptureCubit(
          gh<_i184.GetVoiceCaptureAvailability>(),
          gh<_i695.RequestMicrophonePermission>(),
          gh<_i1073.OpenMicrophoneSettings>(),
          gh<_i1048.StartVoiceCapture>(),
          gh<_i334.StopVoiceCapture>(),
          gh<_i545.CancelVoiceCapture>(),
          gh<_i853.WatchVoiceCaptureUpdates>(),
          gh<_i996.ParseSpokenTransaction>(),
          gh<_i837.WatchAccounts>(),
          gh<_i722.WatchCategories>(),
          gh<_i553.GetCloudTranscriptionConsent>(),
          gh<_i615.SetCloudTranscriptionConsent>(),
        ));
    gh.factory<_i44.AiConversationReadCubit>(() => _i44.AiConversationReadCubit(
          gh<_i817.WatchAiMessages>(),
          gh<_i837.WatchAccounts>(),
          gh<_i42.WatchDebts>(),
        ));
    gh.factory<_i455.ExecuteAiAction>(() => _i455.ExecuteAiAction(
          gh<_i526.CreateBudget>(),
          gh<_i97.CreateGoal>(),
          gh<_i885.CreateCategory>(),
          gh<_i990.CreateTransaction>(),
          gh<_i382.GetCategory>(),
          gh<_i1067.AccountRepository>(),
          gh<_i980.LinkTransactionToDebt>(),
          gh<_i932.DebtRepository>(),
        ));
    gh.factory<_i597.ArchivedGoalsCubit>(() => _i597.ArchivedGoalsCubit(
          gh<_i711.WatchArchivedGoals>(),
          gh<_i14.UnarchiveGoal>(),
          gh<_i837.WatchAccounts>(),
        ));
    gh.factory<_i1047.PendingCapturesCubit>(() => _i1047.PendingCapturesCubit(
          gh<_i593.WatchPendingCaptures>(),
          gh<_i739.WatchIssuerCatalog>(),
          gh<_i837.WatchAccounts>(),
          gh<_i382.GetCategory>(),
        ));
    gh.lazySingleton<_i536.TransactionsListCubit>(
        () => _i536.TransactionsListCubit(
              gh<_i832.WatchTransactions>(),
              gh<_i612.DeleteTransaction>(),
              gh<_i177.RestoreTransaction>(),
              gh<_i837.WatchAccounts>(),
              gh<_i479.WatchBudgetPeriodOptions>(),
              gh<_i788.GetBudgetPeriodAt>(),
              gh<_i248.AccountFilterPreferenceDatasource>(),
              gh<_i941.GetCategorySubtreeIds>(),
            ));
    gh.singleton<_i629.AuthCubit>(() => _i629.AuthCubit(
          gh<_i716.WatchAuthSession>(),
          gh<_i1066.SignOut>(),
        ));
    gh.factory<_i199.HomeCubit>(() => _i199.HomeCubit(
          gh<_i837.WatchAccounts>(),
          gh<_i426.WatchMonthTransactions>(),
          gh<_i188.WatchRecentTransactions>(),
          gh<_i716.WatchAuthSession>(),
          gh<_i773.WatchSyncStatusDetails>(),
          gh<_i177.RestoreTransaction>(),
          gh<_i241.WatchFeaturedBudgetProgress>(),
          gh<_i871.GetBudgetById>(),
          gh<_i559.GetBudgetProgress>(),
          gh<_i738.WatchHasAnyBudget>(),
          gh<_i434.WatchHomeAiInsight>(),
          gh<_i196.WatchPendingScheduledPaymentCount>(),
          gh<_i179.WatchPendingCaptureCount>(),
          gh<_i699.CheckAiAccess>(),
          gh<_i142.GetConversationForInsight>(),
          gh<_i589.DismissHomeInsight>(),
          gh<_i332.RecordHomeInsightShown>(),
        ));
    gh.factory<_i881.RestoreBackup>(() => _i881.RestoreBackup(
          gh<_i418.BackupRepository>(),
          gh<_i639.ParseBackupHeader>(),
        ));
    gh.factory<_i244.BudgetPeriodFilterCubit>(() =>
        _i244.BudgetPeriodFilterCubit(gh<_i479.WatchBudgetPeriodOptions>()));
    gh.factory<_i118.WatchReportsDashboard>(() => _i118.WatchReportsDashboard(
          gh<_i674.GetActiveBudgets>(),
          gh<_i529.WatchGoals>(),
        ));
    gh.factory<_i166.NoticesCubit>(() => _i166.NoticesCubit(
          gh<_i593.WatchPendingCaptures>(),
          gh<_i739.WatchIssuerCatalog>(),
          gh<_i837.WatchAccounts>(),
          gh<_i810.FindDuplicateCandidates>(),
          gh<_i382.GetCategory>(),
          gh<_i371.DiscardPendingCapture>(),
          gh<_i917.RestorePendingCapture>(),
          gh<_i930.DrainAndIngestCaptures>(),
        ));
    gh.factory<_i168.LegalAcceptanceCubit>(() => _i168.LegalAcceptanceCubit(
          gh<_i223.ResolveLegalDocument>(),
          gh<_i836.AcceptLegalDocuments>(),
          gh<_i888.GetLegalManifest>(),
          gh<_i1.LegalDocumentsRepository>(),
        ));
    gh.factory<_i641.RestoreCubit>(() => _i641.RestoreCubit(
          gh<_i639.ParseBackupHeader>(),
          gh<_i881.RestoreBackup>(),
        ));
    gh.lazySingleton<_i959.CaptureShortcutCubit>(
        () => _i959.CaptureShortcutCubit(
              gh<_i461.GetInitialCaptureShortcut>(),
              gh<_i871.WatchCaptureShortcuts>(),
            ));
    gh.factory<_i5.BuildFinancialSnapshot>(() => _i5.BuildFinancialSnapshot(
          gh<_i837.WatchAccounts>(),
          gh<_i902.WatchAccountsOverview>(),
          gh<_i674.GetActiveBudgets>(),
          gh<_i458.GetZeroBasedSummary>(),
          gh<_i529.WatchGoals>(),
          gh<_i42.WatchDebts>(),
          gh<_i722.WatchCategories>(),
          gh<_i645.WatchCategoryBreakdownReport>(),
          gh<_i137.WatchCashflowReport>(),
          gh<_i265.GetScheduledPayments>(),
          gh<_i450.ProjectUpcomingOccurrences>(),
          gh<_i182.GetAppSettings>(),
          gh<_i731.MoneyFormatter>(),
        ));
    gh.factory<_i1059.AdjustBalanceCubit>(
        () => _i1059.AdjustBalanceCubit(gh<_i230.AdjustAccountBalance>()));
    gh.factory<_i1056.AiActionCubit>(() => _i1056.AiActionCubit(
          gh<_i455.ExecuteAiAction>(),
          gh<_i723.UpdateAiProposalStatus>(),
        ));
    gh.factory<_i759.BudgetFormCubit>(() => _i759.BudgetFormCubit(
          gh<_i526.CreateBudget>(),
          gh<_i857.UpdateBudget>(),
          gh<_i871.GetBudgetById>(),
          gh<_i722.WatchCategories>(),
          gh<_i795.BudgetCategoryScopeResolver>(),
          gh<_i33.CountActiveBudgets>(),
        ));
    gh.factory<_i492.GoalContributionCubit>(() => _i492.GoalContributionCubit(
          gh<_i1023.ContributeToGoal>(),
          gh<_i1047.WithdrawFromGoal>(),
          gh<_i837.WatchAccounts>(),
        ));
    gh.lazySingleton<_i730.CaptureIngestObserver>(
        () => _i730.CaptureIngestObserver(
              gh<_i930.DrainAndIngestCaptures>(),
              gh<_i536.WatchIncomingCaptures>(),
              gh<_i474.CrashReporter>(),
            ));
    gh.factory<_i401.SaveCopyCubit>(() => _i401.SaveCopyCubit(
          gh<_i237.CreateFullBackup>(),
          gh<_i936.MarkBackupSaved>(),
        ));
    gh.factory<_i457.DebtFormCubit>(() => _i457.DebtFormCubit(
          gh<_i247.CreateDebt>(),
          gh<_i398.CreateDebtWithOpeningMovement>(),
          gh<_i293.CreateDebtWithLinkedMovement>(),
          gh<_i779.UpdateDebt>(),
          gh<_i425.UpdateInitialMovement>(),
          gh<_i644.DeleteDebt>(),
          gh<_i1003.WatchDebtDetail>(),
          gh<_i837.WatchAccounts>(),
        ));
    gh.factory<_i1057.ResolveAiToolCall>(() => _i1057.ResolveAiToolCall(
          gh<_i832.WatchTransactions>(),
          gh<_i645.WatchCategoryBreakdownReport>(),
          gh<_i137.WatchCashflowReport>(),
          gh<_i837.WatchAccounts>(),
          gh<_i871.GetBudgetById>(),
          gh<_i559.GetBudgetProgress>(),
          gh<_i678.WatchGoalDetail>(),
          gh<_i1003.WatchDebtDetail>(),
          gh<_i470.GetScheduledPaymentDetail>(),
          gh<_i265.GetScheduledPayments>(),
          gh<_i182.GetAppSettings>(),
          gh<_i731.MoneyFormatter>(),
        ));
    gh.factory<_i502.AccountDetailCubit>(() => _i502.AccountDetailCubit(
          gh<_i325.WatchAccountDetail>(),
          gh<_i306.GetAccountNumber>(),
          gh<_i574.SetCardBalancePrimary>(),
          gh<_i807.GetAccountDeletionImpact>(),
          gh<_i79.ArchiveAccount>(),
          gh<_i574.DeleteAccount>(),
          gh<_i486.SecureClipboard>(),
        ));
    gh.factory<_i805.ReportsDashboardCubit>(
        () => _i805.ReportsDashboardCubit(gh<_i118.WatchReportsDashboard>()));
    gh.factory<_i493.WatchInsights>(() => _i493.WatchInsights(
          gh<_i957.WatchUpcomingChargeInsights>(),
          gh<_i769.WatchPendingConfirmationInsights>(),
          gh<_i1051.WatchGoalMilestoneInsights>(),
          gh<_i173.NotificationPreferences>(),
        ));
    gh.factory<_i414.DebtPaymentCubit>(() => _i414.DebtPaymentCubit(
          gh<_i135.RegisterDebtCashEvent>(),
          gh<_i62.RegisterDebtLedgerEvent>(),
          gh<_i837.WatchAccounts>(),
          gh<_i554.DebtPaymentTogglePreferenceDatasource>(),
          gh<_i382.GetCategory>(),
        ));
    gh.factory<_i117.ScheduledPaymentFormCubit>(
        () => _i117.ScheduledPaymentFormCubit(
              gh<_i242.CreateScheduledPayment>(),
              gh<_i843.UpdateScheduledPayment>(),
              gh<_i470.GetScheduledPaymentDetail>(),
              gh<_i452.SetScheduledPaymentTags>(),
              gh<_i636.DeleteScheduledPayment>(),
              gh<_i837.WatchAccounts>(),
              gh<_i175.EnsureNotificationPermission>(),
            ));
    gh.factory<_i531.AccountsListCubit>(() => _i531.AccountsListCubit(
          gh<_i837.WatchAccounts>(),
          gh<_i902.WatchAccountsOverview>(),
          gh<_i787.ReorderAccounts>(),
        ));
    gh.factory<_i563.InsightsCubit>(
        () => _i563.InsightsCubit(gh<_i493.WatchInsights>()));
    gh.factory<_i433.AiChatCubit>(() => _i433.AiChatCubit(
          gh<_i61.ResumeOrCreateAiConversation>(),
          gh<_i196.StartNewAiConversation>(),
          gh<_i817.WatchAiMessages>(),
          gh<_i782.AppendAiMessage>(),
          gh<_i5.BuildFinancialSnapshot>(),
          gh<_i598.SendAiTurn>(),
          gh<_i1057.ResolveAiToolCall>(),
          gh<_i837.WatchAccounts>(),
          gh<_i42.WatchDebts>(),
          gh<_i1026.AiClientContextProvider>(),
          gh<_i146.LinkInsightToConversation>(),
          gh<_i716.WatchAuthSession>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i77.RegisterModule {}
