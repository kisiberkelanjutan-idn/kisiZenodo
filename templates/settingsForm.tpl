<script>
	$(function() {ldelim}
		$('#kisiZenodoSettingsForm').pkpHandler('$.pkp.controllers.form.AjaxFormHandler');
		$('#kisiZenodoSettingsForm').on('click', '.kz-eye-btn', function() {ldelim}
			var targetId = $(this).attr('data-target');
			var inp = targetId ? document.getElementById(targetId) : null;
			if (!inp) return;
			var isPw = (inp.type === 'password');
			inp.type = isPw ? 'text' : 'password';
			$(this).text(isPw ? 'Sembunyikan' : 'Tampilkan');
			$(this).attr('aria-pressed', isPw ? 'true' : 'false');
		{rdelim});
	{rdelim});
</script>

<style>
	.kisi-zenodo-cfg {
		font-family: "Plus Jakarta Sans", "Inter", system-ui, -apple-system, sans-serif;
		font-size: 13px;
		line-height: 1.5;
		color: #0f172a;
		background: #f8fafc;
		padding: 8px;
		border-radius: 10px;
	}
	.kisi-zenodo-cfg * {
		box-sizing: border-box;
	}
	.kisi-zenodo-cfg .kz-status-card {
		display: flex;
		align-items: center;
		justify-content: space-between;
		flex-wrap: wrap;
		gap: 12px;
		background: #ffffff;
		border: 1px solid #e2e8f0;
		border-radius: 10px;
		padding: 14px 16px;
		margin-bottom: 16px;
		box-shadow: 0 1px 3px rgba(15, 23, 42, 0.05);
	}
	.kisi-zenodo-cfg .kz-status-card.is-ready {
		border-left: 4px solid #0f766e;
	}
	.kisi-zenodo-cfg .kz-status-card.is-warn {
		border-left: 4px solid #d97706;
	}
	.kisi-zenodo-cfg .kz-status-card.is-locked {
		border-left: 4px solid #dc2626;
	}
	.kisi-zenodo-cfg .kz-status-main {
		display: flex;
		align-items: flex-start;
		gap: 10px;
	}
	.kisi-zenodo-cfg .kz-status-dot {
		width: 10px;
		height: 10px;
		border-radius: 999px;
		margin-top: 5px;
		flex-shrink: 0;
	}
	.kisi-zenodo-cfg .kz-dot-green {
		background: #10b981;
		box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.16);
	}
	.kisi-zenodo-cfg .kz-dot-amber {
		background: #f59e0b;
		box-shadow: 0 0 0 4px rgba(245, 158, 11, 0.16);
	}
	.kisi-zenodo-cfg .kz-dot-red {
		background: #ef4444;
		box-shadow: 0 0 0 4px rgba(239, 68, 68, 0.16);
	}
	.kisi-zenodo-cfg .kz-status-title {
		font-weight: 700;
		font-size: 13.5px;
		color: #0f172a;
	}
	.kisi-zenodo-cfg .kz-status-meta {
		display: flex;
		flex-wrap: wrap;
		gap: 6px;
		margin-top: 4px;
	}
	.kisi-zenodo-cfg .kz-pill {
		display: inline-flex;
		align-items: center;
		gap: 4px;
		font-size: 11.5px;
		font-weight: 600;
		padding: 2px 8px;
		border-radius: 999px;
		background: #f1f5f9;
		color: #334155;
		border: 1px solid #e2e8f0;
	}
	.kisi-zenodo-cfg .kz-pill-ok {
		background: #dcfce7;
		color: #166534;
		border-color: #bbf7d0;
	}
	.kisi-zenodo-cfg .kz-pill-warn {
		background: #fef3c7;
		color: #92400e;
		border-color: #fde68a;
	}
	.kisi-zenodo-cfg .kz-pill-lock {
		background: #fee2e2;
		color: #991b1b;
		border-color: #fecaca;
	}
	.kisi-zenodo-cfg .kz-btn-link {
		display: inline-flex;
		align-items: center;
		gap: 6px;
		background: #0f766e;
		color: #ffffff !important;
		text-decoration: none;
		font-weight: 600;
		padding: 8px 14px;
		border-radius: 7px;
		white-space: nowrap;
		font-size: 12.5px;
		transition: background 0.15s ease;
	}
	.kisi-zenodo-cfg .kz-btn-link:hover {
		background: #115e59;
	}
	.kisi-zenodo-cfg .kz-card {
		border: 1px solid #e2e8f0;
		border-radius: 10px;
		padding: 16px;
		margin-bottom: 12px;
		background: #ffffff;
		box-shadow: 0 1px 3px rgba(15, 23, 42, 0.04);
	}
	.kisi-zenodo-cfg details.kz-accordion {
		border: 1px solid #e2e8f0;
		border-radius: 10px;
		background: #ffffff;
		margin-bottom: 12px;
		overflow: hidden;
		box-shadow: 0 1px 3px rgba(15, 23, 42, 0.04);
	}
	.kisi-zenodo-cfg details.kz-accordion > summary {
		list-style: none;
		cursor: pointer;
		padding: 12px 16px;
		background: #ffffff;
		font-size: 13.5px;
		font-weight: 700;
		color: #0f172a;
		display: flex;
		align-items: center;
		justify-content: space-between;
		gap: 10px;
		user-select: none;
	}
	.kisi-zenodo-cfg details.kz-accordion > summary::-webkit-details-marker {
		display: none;
	}
	.kisi-zenodo-cfg details.kz-accordion > summary:hover {
		background: #f8fafc;
	}
	.kisi-zenodo-cfg details.kz-accordion[open] > summary {
		border-bottom: 1px solid #f1f5f9;
	}
	.kisi-zenodo-cfg .kz-acc-right {
		display: inline-flex;
		align-items: center;
		gap: 8px;
		font-size: 11.5px;
		font-weight: 600;
		color: #64748b;
	}
	.kisi-zenodo-cfg .kz-acc-chevron {
		transition: transform 0.15s ease;
	}
	.kisi-zenodo-cfg details.kz-accordion:not([open]) .kz-acc-chevron {
		transform: rotate(-90deg);
	}
	.kisi-zenodo-cfg .kz-acc-body {
		padding: 14px 16px;
	}
	.kisi-zenodo-cfg .kz-field {
		margin-bottom: 12px;
	}
	.kisi-zenodo-cfg .kz-field:last-child {
		margin-bottom: 0;
	}
	.kisi-zenodo-cfg label.kz-label {
		display: flex;
		align-items: center;
		justify-content: space-between;
		flex-wrap: wrap;
		gap: 6px;
		font-weight: 600;
		margin-bottom: 5px;
		color: #334155;
		font-size: 12.5px;
	}
	.kisi-zenodo-cfg .kz-token-wrap {
		display: flex;
		align-items: stretch;
		gap: 6px;
	}
	.kisi-zenodo-cfg .kz-token-wrap input {
		flex: 1 1 auto;
		min-width: 0;
	}
	.kisi-zenodo-cfg .kz-eye-btn {
		flex-shrink: 0;
		padding: 0 12px;
		border: 1px solid #cbd5e1;
		border-radius: 6px;
		background: #f8fafc;
		color: #334155;
		font-size: 12px;
		font-weight: 600;
		cursor: pointer;
	}
	.kisi-zenodo-cfg .kz-eye-btn:hover {
		background: #e2e8f0;
		color: #0f172a;
	}
	.kisi-zenodo-cfg input[type="text"],
	.kisi-zenodo-cfg input[type="password"],
	.kisi-zenodo-cfg select {
		width: 100%;
		box-sizing: border-box;
		padding: 8px 10px;
		border: 1px solid #cbd5e1;
		border-radius: 6px;
		font-size: 13px;
		background: #ffffff;
		color: #0f172a;
	}
	.kisi-zenodo-cfg input[type="text"]:focus,
	.kisi-zenodo-cfg input[type="password"]:focus,
	.kisi-zenodo-cfg select:focus {
		outline: none;
		border-color: #0f766e;
		box-shadow: 0 0 0 3px rgba(15, 118, 110, 0.12);
	}
	.kisi-zenodo-cfg .kz-hint {
		font-size: 11.5px;
		color: #64748b;
		margin-top: 4px;
	}
	.kisi-zenodo-cfg .kz-badge-ok {
		display: inline-block;
		background: #dcfce7;
		color: #166534;
		font-size: 11px;
		font-weight: 600;
		padding: 2px 8px;
		border-radius: 999px;
	}
	.kisi-zenodo-cfg .kz-badge-empty {
		display: inline-block;
		background: #f1f5f9;
		color: #64748b;
		font-size: 11px;
		font-weight: 600;
		padding: 2px 8px;
		border-radius: 999px;
	}
	.kisi-zenodo-cfg .kz-badge-lock {
		display: inline-block;
		background: #fee2e2;
		color: #991b1b;
		font-size: 11px;
		font-weight: 600;
		padding: 2px 8px;
		border-radius: 999px;
	}
	.kisi-zenodo-cfg .kz-check {
		display: flex;
		align-items: flex-start;
		gap: 8px;
		margin-bottom: 8px;
		font-size: 12.5px;
	}
	.kisi-zenodo-cfg .kz-check:last-child {
		margin-bottom: 0;
	}
	.kisi-zenodo-cfg .kz-check input[type="checkbox"] {
		margin-top: 3px;
	}
	.kisi-zenodo-cfg .kz-grid-2 {
		display: grid;
		grid-template-columns: 1fr 1fr;
		gap: 12px;
	}
	@media (max-width: 640px) {
		.kisi-zenodo-cfg .kz-grid-2 {
			grid-template-columns: 1fr;
		}
	}
</style>

{assign var="activeTokenReady" value=(($environment === 'production' && $hasProductionToken) || ($environment !== 'production' && $hasSandboxToken))}

<form class="pkp_form kisi-zenodo-cfg" id="kisiZenodoSettingsForm" method="post" action="{url router=$smarty.const.ROUTE_COMPONENT op="manage" category="generic" plugin=$pluginName verb="settings" save=true}">
	{csrf}
	{include file="controllers/notification/inPlaceNotification.tpl" notificationId="kisiZenodoSettingsNotification"}

	<!-- Visual Integration Status Card -->
	<div class="kz-status-card {if !$isLicensed}is-locked{elseif $activeTokenReady}is-ready{else}is-warn{/if}">
		<div class="kz-status-main">
			<span class="kz-status-dot {if !$isLicensed}kz-dot-red{elseif $activeTokenReady}kz-dot-green{else}kz-dot-amber{/if}"></span>
			<div>
				<div class="kz-status-title">
					{if !$isLicensed}
						Status Integrasi: Aktivasi Lisensi Diperlukan
					{elseif $activeTokenReady}
						Status Integrasi: Siap Terhubung ke Zenodo API v2 ({if $environment === 'production'}Production{else}Sandbox{/if})
					{else}
						Status Integrasi: Token API {if $environment === 'production'}Production{else}Sandbox{/if} Belum Diisi
					{/if}
				</div>
				<div class="kz-status-meta">
					{if $isLicensed}
						<span class="kz-pill kz-pill-ok">&#10003; {translate key="plugins.generic.kisiZenodo.settings.licenseActive"}</span>
					{else}
						<span class="kz-pill kz-pill-lock">&#128274; {translate key="plugins.generic.kisiZenodo.settings.licenseLocked"}</span>
					{/if}
					<span class="kz-pill">Mode: {if $environment === 'production'}Production{else}Sandbox{/if}</span>
					<span class="kz-pill {if $activeTokenReady}kz-pill-ok{else}kz-pill-warn{/if}">
						Token: {if $activeTokenReady}Tersimpan{else}Kosong{/if}
					</span>
				</div>
			</div>
		</div>
		{if $managerUrl}
			<a class="kz-btn-link" href="{$managerUrl|escape}" target="_blank" rel="noopener">
				{translate key="plugins.generic.kisiZenodo.settings.openManager"} &rarr;
			</a>
		{/if}
	</div>

	<!-- Primary Environment Selector -->
	<div class="kz-card">
		<div class="kz-field">
			<label class="kz-label" for="kz-environment">
				<span>{translate key="plugins.generic.kisiZenodo.settings.environment"}</span>
			</label>
			<select id="kz-environment" name="environment">
				<option value="sandbox"{if $environment !== 'production'} selected{/if}>
					{translate key="plugins.generic.kisiZenodo.settings.environment.sandbox"}
				</option>
				<option value="production"{if $environment === 'production'} selected{/if}>
					{translate key="plugins.generic.kisiZenodo.settings.environment.production"}
				</option>
			</select>
			<div class="kz-hint">{translate key="plugins.generic.kisiZenodo.settings.environment.help"}</div>
		</div>
	</div>

	<!-- Accordion 1: License Activation (Auto-collapsed when already licensed) -->
	<details class="kz-accordion"{if !$isLicensed} open{/if}>
		<summary>
			<span>&#128273; {translate key="plugins.generic.kisiZenodo.settings.licenseSection"}</span>
			<span class="kz-acc-right">
				{if $isLicensed}
					<span class="kz-badge-ok">&#10003; {translate key="plugins.generic.kisiZenodo.settings.licenseActive"}</span>
				{else}
					<span class="kz-badge-lock">&#128274; {translate key="plugins.generic.kisiZenodo.settings.licenseLocked"}</span>
				{/if}
				<span class="kz-acc-chevron">&#9662;</span>
			</span>
		</summary>
		<div class="kz-acc-body">
			<div class="kz-field">
				<label class="kz-label" for="kz-activation-token">
					<span>{translate key="plugins.generic.kisiZenodo.settings.activationToken"}</span>
					{if $isLicensed}
						<span class="kz-badge-ok">&#10003; {$licenseInfo.holder|escape} &middot; {$licenseInfo.domainRule|escape}</span>
					{/if}
				</label>
				<div class="kz-token-wrap">
					<input
						type="password"
						id="kz-activation-token"
						name="activationToken"
						value=""
						autocomplete="new-password"
						placeholder="{if $isLicensed}&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull; ({$activationTokenHint|escape}){else}{translate key="plugins.generic.kisiZenodo.settings.activationPlaceholder"}{/if}"
					/>
					<button type="button" class="kz-eye-btn" data-target="kz-activation-token" aria-pressed="false">Tampilkan</button>
				</div>
				<div class="kz-hint">
					{if $currentHost}Domain server: <strong>{$currentHost|escape}</strong>. {/if}{translate key="plugins.generic.kisiZenodo.settings.licenseHelp"}
					{if !$isLicensed && $hasActivationToken && $licenseInfo.reason}
						<br /><span style="color:#b91c1c; font-weight:600;">{$licenseInfo.reason|escape}</span>
					{/if}
				</div>
				{if $hasActivationToken}
					<label class="kz-check" style="margin-top:8px; font-size:12px; color:#475569;">
						<input type="checkbox" name="clearActivationToken" value="1" />
						<span>{translate key="plugins.generic.kisiZenodo.settings.clearActivationToken"}</span>
					</label>
				{/if}
			</div>
		</div>
	</details>

	<!-- Accordion 2: Production API & Community -->
	<details class="kz-accordion"{if $environment === 'production'} open{/if}>
		<summary>
			<span>&#127760; {translate key="plugins.generic.kisiZenodo.settings.productionSection"}</span>
			<span class="kz-acc-right">
				{if $hasProductionToken}
					<span class="kz-badge-ok">&#10003; {$productionTokenHint|escape}</span>
				{else}
					<span class="kz-badge-empty">{translate key="plugins.generic.kisiZenodo.settings.tokenEmptyHint"}</span>
				{/if}
				<span class="kz-acc-chevron">&#9662;</span>
			</span>
		</summary>
		<div class="kz-acc-body">
			<div class="kz-field">
				<label class="kz-label" for="kz-prod-token">
					<span>{translate key="plugins.generic.kisiZenodo.settings.productionToken"}</span>
				</label>
				<div class="kz-token-wrap">
					<input
						type="password"
						id="kz-prod-token"
						name="productionToken"
						value=""
						autocomplete="new-password"
						placeholder="{if $hasProductionToken}&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull; ({$productionTokenHint|escape}){else}{translate key="plugins.generic.kisiZenodo.settings.tokenPlaceholderNew"}{/if}"
					/>
					<button type="button" class="kz-eye-btn" data-target="kz-prod-token" aria-pressed="false">Tampilkan</button>
				</div>
				{if $hasProductionToken}
					<label class="kz-check" style="margin-top:8px; font-size:12px; color:#475569;">
						<input type="checkbox" name="clearProductionToken" value="1" />
						<span>{translate key="plugins.generic.kisiZenodo.settings.clearToken"}</span>
					</label>
				{/if}
			</div>
			<div class="kz-field">
				<label class="kz-label" for="kz-prod-comm">
					<span>{translate key="plugins.generic.kisiZenodo.settings.productionCommunity"}</span>
				</label>
				<input type="text" id="kz-prod-comm" name="productionCommunity" value="{$productionCommunity|escape}" placeholder="kisibsmk" />
				<div class="kz-hint">https://zenodo.org/communities/{$productionCommunity|default:'kisibsmk'|escape}</div>
			</div>
		</div>
	</details>

	<!-- Accordion 3: Sandbox API & Community -->
	<details class="kz-accordion"{if $environment !== 'production'} open{/if}>
		<summary>
			<span>&#129514; {translate key="plugins.generic.kisiZenodo.settings.sandboxSection"}</span>
			<span class="kz-acc-right">
				{if $hasSandboxToken}
					<span class="kz-badge-ok">&#10003; {$sandboxTokenHint|escape}</span>
				{else}
					<span class="kz-badge-empty">{translate key="plugins.generic.kisiZenodo.settings.tokenEmptyHint"}</span>
				{/if}
				<span class="kz-acc-chevron">&#9662;</span>
			</span>
		</summary>
		<div class="kz-acc-body">
			<div class="kz-field">
				<label class="kz-label" for="kz-sandbox-token">
					<span>{translate key="plugins.generic.kisiZenodo.settings.sandboxToken"}</span>
				</label>
				<div class="kz-token-wrap">
					<input
						type="password"
						id="kz-sandbox-token"
						name="sandboxToken"
						value=""
						autocomplete="new-password"
						placeholder="{if $hasSandboxToken}&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull; ({$sandboxTokenHint|escape}){else}{translate key="plugins.generic.kisiZenodo.settings.tokenPlaceholderNew"}{/if}"
					/>
					<button type="button" class="kz-eye-btn" data-target="kz-sandbox-token" aria-pressed="false">Tampilkan</button>
				</div>
				{if $hasSandboxToken}
					<label class="kz-check" style="margin-top:8px; font-size:12px; color:#475569;">
						<input type="checkbox" name="clearSandboxToken" value="1" />
						<span>{translate key="plugins.generic.kisiZenodo.settings.clearToken"}</span>
					</label>
				{/if}
			</div>
			<div class="kz-field">
				<label class="kz-label" for="kz-sandbox-comm">
					<span>{translate key="plugins.generic.kisiZenodo.settings.sandboxCommunity"}</span>
				</label>
				<input type="text" id="kz-sandbox-comm" name="sandboxCommunity" value="{$sandboxCommunity|escape}" placeholder="e.g. kisibsmk-sandbox" />
			</div>
		</div>
	</details>

	<!-- Accordion 4: Metadata Defaults (ISSN & License) -->
	<details class="kz-accordion">
		<summary>
			<span>&#127991;&#65039; {translate key="plugins.generic.kisiZenodo.settings.metadataSection"}</span>
			<span class="kz-acc-right">
				<span>ISSN {$defaultIssn|default:'—'|escape} &middot; {$defaultLicense|default:'cc-by-4.0'|escape}</span>
				<span class="kz-acc-chevron">&#9662;</span>
			</span>
		</summary>
		<div class="kz-acc-body">
			<div class="kz-grid-2">
				<div class="kz-field">
					<label class="kz-label" for="kz-issn">{translate key="plugins.generic.kisiZenodo.settings.defaultIssn"}</label>
					<input type="text" id="kz-issn" name="defaultIssn" value="{$defaultIssn|escape}" placeholder="3062-9063" />
				</div>
				<div class="kz-field">
					<label class="kz-label" for="kz-license">{translate key="plugins.generic.kisiZenodo.settings.defaultLicense"}</label>
					<select id="kz-license" name="defaultLicense">
						{foreach from=$licenseOptions key=licId item=licLabel}
							<option value="{$licId|escape}"{if $defaultLicense === $licId} selected{/if}>{$licLabel|escape}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</details>

	<!-- Accordion 5: Automation Options -->
	<details class="kz-accordion">
		<summary>
			<span>&#9881;&#65039; {translate key="plugins.generic.kisiZenodo.settings.automationSection"}</span>
			<span class="kz-acc-right">
				<span>{if $autoPublish}Auto-Publish{else}Manual Publish{/if}</span>
				<span class="kz-acc-chevron">&#9662;</span>
			</span>
		</summary>
		<div class="kz-acc-body">
			<label class="kz-check">
				<input type="checkbox" name="autoPreReserve" value="1"{if $autoPreReserve} checked{/if} />
				<span>{translate key="plugins.generic.kisiZenodo.settings.autoPreReserve"}</span>
			</label>
			<label class="kz-check">
				<input type="checkbox" name="autoPublish" value="1"{if $autoPublish} checked{/if} />
				<span>{translate key="plugins.generic.kisiZenodo.settings.autoPublish"}</span>
			</label>
			<label class="kz-check">
				<input type="checkbox" name="replaceDocxOnPublish" value="1"{if $replaceDocxOnPublish} checked{/if} />
				<span>{translate key="plugins.generic.kisiZenodo.settings.replaceDocxOnPublish"}</span>
			</label>
		</div>
	</details>

	{fbvFormButtons submitText="common.save"}
</form>
