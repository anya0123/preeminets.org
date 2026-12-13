{**
 * plugins/themes/preeminent/templates/frontend/pages/userRegister.tpl
 *
 * Archive.org-styled registration card with responsive multi-column form layout.
 *}
{include file="frontend/components/header.tpl" pageTitle="user.register"}

{assign var="siteContextId" value=PKP\core\PKPApplication::SITE_CONTEXT_ID|intval}

<div class="page page_register archive_auth_shell archive_auth_wide">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="user.register"}

	<div class="archive_auth_card">
		<div class="archive_auth_header">
			<h1>{translate key="user.register"}</h1>
			<p class="archive_muted_note">Create a reader, author, or reviewer account across Preeminent Welfare Society's open-access collections. {translate key="common.requiredField"}</p>
		</div>

		<form class="cmp_form register archive_form archive_register_form" id="register" method="post" action="{url op="register"}" role="form">
			{if $orcidEnabled}
				{include file="form/orcidProfile.tpl"}
			{/if}

			{csrf}

			{if $source}
				<input type="hidden" name="source" value="{$source|escape}" />
			{/if}

			{include file="common/formErrors.tpl"}

			{include file="frontend/components/registrationForm.tpl"}

			{if $currentContext}
				<fieldset class="consent archive_fieldset_box">
					<legend>Privacy &amp; Notifications</legend>
					{if $currentContext->getData('privacyStatement')}
						<div class="fields">
							<div class="optin optin-privacy">
								<label class="archive_check_label">
									<input type="checkbox" name="privacyConsent" value="1"{if $privacyConsent} checked="checked"{/if}>
									{capture assign="privacyUrl"}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="privacy"}{/capture}
									<span>{translate key="user.register.form.privacyConsent" privacyUrl=$privacyUrl}</span>
								</label>
							</div>
						</div>
					{/if}
					<div class="fields">
						<div class="optin optin-email">
							<label class="archive_check_label">
								<input type="checkbox" name="emailConsent" value="1"{if $emailConsent} checked="checked"{/if}>
								<span>{translate key="user.register.form.emailConsent"}</span>
							</label>
						</div>
					</div>
				</fieldset>

				{assign var=contextId value=$currentContext->getId()}
				{assign var=userCanRegisterReviewer value=0}
				{foreach from=$reviewerUserGroups[$contextId] item=userGroup}
					{if $userGroup->permitSelfRegistration}
						{assign var=userCanRegisterReviewer value=$userCanRegisterReviewer+1}
					{/if}
				{/foreach}
				{if $userCanRegisterReviewer}
					<fieldset class="reviewer archive_fieldset_box">
						{if $userCanRegisterReviewer > 1}
							<legend>{translate key="user.reviewerPrompt"}</legend>
							{capture assign="checkboxLocaleKey"}user.reviewerPrompt.userGroup{/capture}
						{else}
							<legend>Peer Review Participation</legend>
							{capture assign="checkboxLocaleKey"}user.reviewerPrompt.optin{/capture}
						{/if}
						<div class="fields">
							<div id="reviewerOptinGroup" class="optin">
								{foreach from=$reviewerUserGroups[$contextId] item=userGroup}
									{if $userGroup->permitSelfRegistration}
										<label class="archive_check_label">
											{assign var="userGroupId" value=$userGroup->id}
											<input type="checkbox" name="reviewerGroup[{$userGroupId}]" value="1"{if in_array($userGroupId, $userGroupIds)} checked="checked"{/if}>
											<span>{translate key=$checkboxLocaleKey userGroup=$userGroup->getLocalizedData('name')}</span>
										</label>
									{/if}
								{/foreach}
							</div>
							<div id="reviewerInterests" class="reviewer_interests">
								<label>
									<span class="label">{translate key="user.interests"}</span>
									<input type="text" name="interests" id="interests" value="{$interests|default:""|escape}">
								</label>
							</div>
						</div>
					</fieldset>
				{/if}
			{/if}

			{include file="frontend/components/registrationFormContexts.tpl"}

			{if !$currentContext}
				<fieldset class="consent archive_fieldset_box">
					<legend>Reviewer Interests &amp; Privacy</legend>
					<div class="fields">
						<div class="reviewer_nocontext_interests">
							<label>
								<span class="label">{translate key="user.register.noContextReviewerInterests"}</span>
								<input type="text" name="interests" id="interests" value="{$interests|default:""|escape}">
							</label>
						</div>
						{if $siteWidePrivacyStatement}
							<div class="optin optin-privacy">
								<label class="archive_check_label">
									<input type="checkbox" name="privacyConsent[{$siteContextId}]" id="privacyConsent[{$siteContextId}]" value="1"{if $privacyConsent[$siteContextId]} checked="checked"{/if}>
									{capture assign="privacyUrl"}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="privacy"}{/capture}
									<span>{translate key="user.register.form.privacyConsent" privacyUrl=$privacyUrl}</span>
								</label>
							</div>
						{/if}
						<div class="optin optin-email">
							<label class="archive_check_label">
								<input type="checkbox" name="emailConsent" value="1"{if $emailConsent} checked="checked"{/if}>
								<span>{translate key="user.register.form.emailConsent"}</span>
							</label>
						</div>
					</div>
				</fieldset>
			{/if}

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
				<button class="submit preeminent_btn_primary" type="submit">
					{translate key="user.register"}
				</button>

				{capture assign="rolesProfileUrl"}{url page="user" op="profile" path="roles"}{/capture}
				<div class="archive_auth_switch">
					<span>Already have an account?</span>
					<a href="{url page="login" source=$rolesProfileUrl}" class="login">{translate key="user.login"}</a>
				</div>
			</div>
		</form>
	</div>
</div>

{include file="frontend/components/footer.tpl"}
