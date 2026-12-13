{**
 * plugins/themes/preeminent/templates/frontend/pages/userLogin.tpl
 *
 * Archive.org-styled centered sign-in card.
 *}
{include file="frontend/components/header.tpl" pageTitle="user.login"}

<div class="page page_login archive_auth_shell">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="user.login"}

	<div class="archive_auth_card">
		<div class="archive_auth_header">
			<h1>{translate key="user.login"}</h1>
			<p class="archive_muted_note">Sign in to access your Preeminent Archive dashboard, submissions, and reading lists.</p>
		</div>

		{if $loginMessage}
			<div class="cmp_notification notice">
				{translate key=$loginMessage}
			</div>
		{/if}

		<form class="cmp_form cmp_form login archive_form" id="login" method="post" action="{$loginUrl}" role="form">
			{csrf}

			{if $error}
				<div class="pkp_form_error">
					{translate key=$error reason=$reason}
				</div>
			{/if}

			<input type="hidden" name="source" value="{$source|default:""|escape}" />

			<fieldset class="fields">
				<legend class="pkp_screen_reader">{translate key="user.login"}</legend>
				<div class="username">
					<label>
						<span class="label">
							{translate key="user.usernameOrEmail"}
							<span class="required" aria-hidden="true">*</span>
							<span class="pkp_screen_reader">{translate key="common.required"}</span>
						</span>
						<input type="text" name="username" id="username" value="{$username|default:""|escape}" required aria-required="true" autocomplete="username">
					</label>
				</div>
				<div class="password">
					<label>
						<span class="label archive_label_row">
							<span>
								{translate key="user.password"}
								<span class="required" aria-hidden="true">*</span>
								<span class="pkp_screen_reader">{translate key="common.required"}</span>
							</span>
							<a class="archive_forgot_link" href="{url page="login" op="lostPassword"}">
								{translate key="user.login.forgotPassword"}
							</a>
						</span>
						<input type="password" name="password" id="password" value="{$password|default:""|escape}" password="true" maxlength="32" required aria-required="true" autocomplete="current-password">
					</label>
				</div>
				<div class="remember checkbox">
					<label class="archive_check_label">
						<input type="checkbox" name="remember" id="remember" value="1"{if $remember} checked="checked"{/if}>
						<span>{translate key="user.login.rememberUsernameAndPassword"}</span>
					</label>
				</div>

				{if $recaptchaPublicKey}
					<fieldset class="recaptcha_wrapper">
						<div class="fields">
							<div class="recaptcha">
								<div class="g-recaptcha" data-sitekey="{$recaptchaPublicKey|escape}"></div>
								<label for="g-recaptcha-response" style="display:none;" hidden>Recaptcha response</label>
							</div>
						</div>
					</fieldset>
				{/if}

				{if $altchaEnabled}
					<fieldset class="altcha_wrapper">
						<div class="fields">
							<altcha-widget challengejson='{$altchaChallenge|@json_encode}' floating></altcha-widget>
						</div>
					</fieldset>
				{/if}

				<div class="buttons archive_auth_actions">
					<button class="submit preeminent_btn_primary archive_btn_block" type="submit">
						{translate key="user.login"}
					</button>

					{if !$disableUserReg}
						{capture assign=registerUrl}{url page="user" op="register" source=$source}{/capture}
						<div class="archive_auth_switch">
							<span>New to Preeminent Digital Archive?</span>
							<a href="{$registerUrl}" class="register">{translate key="user.login.registerNewAccount"}</a>
						</div>
					{/if}
				</div>
			</fieldset>
		</form>
	</div>
</div>

{include file="frontend/components/footer.tpl"}
