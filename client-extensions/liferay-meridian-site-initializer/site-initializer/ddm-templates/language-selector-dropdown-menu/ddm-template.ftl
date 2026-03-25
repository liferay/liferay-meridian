<#if entries?has_content>
	<#assign
		normalizedDefaultLanguageId = stringUtil.replace(languageId, "_", "-")
		triggerAriaLabel = languageUtil.format(locale, "select-a-language.-current-language-x", normalizedDefaultLanguageId, false)
		triggerTitle = languageUtil.get(locale, "select-a-language")
	/>

	<div class="language-selector dropdown">
		<button
			aria-expanded="false"
			aria-haspopup="true"
			class="btn btn-unstyled dropdown-toggle"
			data-toggle="liferay-dropdown"
			title="${triggerTitle}"
			type="button"
		>
			<@clay.icon symbol=stringUtil.toLowerCase(normalizedDefaultLanguageId) />
			<span aria-label="${triggerAriaLabel}">${stringUtil.toUpperCase(locale.getLanguage())}</span>
		</button>

		<div class="dropdown-menu" role="presentation">
			<ul class="list-unstyled" role="menu">
				<#list entries as entry>
					<#if !entry.isSelected() && !entry.isDisabled()>
						<#assign
							languageLabel = entry.getLongDisplayName()?remove_ending("[beta]")?trim?capitalize
							normalizedDefaultLanguageId = stringUtil.toLowerCase(stringUtil.replace(entry.getLanguageId(), "_", "-"))
						/>

						<li role="presentation">
							<a class="dropdown-item" href="${entry.getURL()}" role="menuitem" tabindex="-1">
								<@clay.icon symbol=normalizedDefaultLanguageId />
								<span class="text-nowrap">${languageLabel}</span>
							</a>
						</li>
					</#if>
				</#list>
			</ul>
		</div>
	</div>

	<style type="text/css">
		.language-selector {
			display: inline-block;

			button {
				align-items: center;
				background: transparent;
				border: none;
				color: var(--gray-600);
				display: inline-grid;
				font: -webkit-small-control;
				grid-template-columns: 1.5rem auto;
				gap: 0.25rem;
				padding: 0.5rem 1rem;

				&:hover,
				&:focus,
				&:focus-visible {
					background-color: var(--gray-100);
					color: var(--body-color);
				}
			}

			.lexicon-icon {
				font-size: 1.25rem;
				margin-top: 0;
			}

			.dropdown-menu {
				max-height: 300px;
				max-width: none;
				min-inline-size: 0;
				overflow-x: hidden;
				transition: width 0.5s;
				width: 3.5rem;

				&:hover,
				&:focus-within {
					width: auto;
					width: calc-size(max-content, size);
				}

				.dropdown-item {
					align-items: center;
					display: grid;
					font-weight: var(--font-weight-normal);
					grid-template-columns: 1.5rem auto;
					gap: 0.5rem;
					transition-duration: 0.25s;
				}
			}
		}
	</style>
</#if>