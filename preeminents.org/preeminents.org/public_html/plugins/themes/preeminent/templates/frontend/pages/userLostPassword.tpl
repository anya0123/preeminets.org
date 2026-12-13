{**
 * plugins/themes/preeminent/templates/frontend/pages/userLostPassword.tpl
 *
 * Archive.org-styled password reset card.
 *}
{include file="frontend/components/header.tpl" pageTitle="user.login.resetPassword"}

<div class="page page_lost_password archive_auth_shell">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="user.login.resetPassword"}

	<div class="archive_auth_card">
		<div class="archive_auth_header">
			<h1>{translate key="user.login.resetPassword"}</h1>
			<p class="archive_muted_note">{translate key="user.login.resetPasswordInstructions"}</p>
		</div>

		<form class="cmp_form lost_password archive_form" id="lostPasswordForm" action="{url page="login" op="requestResetPassword"}" method="post" role="form">
			{csrf}
			{if $error}
				<div class="pkp_form_error">
					{translate key=$error reason=$reason}
				</div>
			{/if}

			<div class="fields">
				<div class="email">
					<label>
						<span class="label">
							{translate key="user.login.registeredEmail"}
							<span class="required" aria-hidden="true">*</span>
							<span class="pkp_screen_reader">{translate key="common.required"}</span>
						</span>
						<input type="email" name="email" id="email" value="{$email|escape}" required aria-required="true" autocomplete="email">
					</label>
				</div>

				{if $altchaEnabled}
					<fieldset class="altcha_wrapper">
						<div class="fields">
							<altcha-widget challengejson='{$altchaChallenge|@json_encode}' floating></altcha-widget>
						</div>
					</fieldset>
				{/if}

				<div class="buttons archive_auth_actions">
					<button class="submit preeminent_btn_primary archive_btn_block" type="submit">
						{translate key="user.login.resetPassword"}
					</button>

					<div class="archive_auth_switch">
						<a href="{url page="login"}">Back to Login</a>
						{if !$disableUserReg}
							{capture assign=registerUrl}{url page="user" op="register" source=$source}{/capture}
							<span>·</span>
							<a href="{$registerUrl}" class="register">{translate key="user.login.registerNewAccount"}</a>
						{/if}
					</div>
				</div>
			</div>
		</form>
	</div>
</div>

{include file="frontend/components/footer.tpl"}
