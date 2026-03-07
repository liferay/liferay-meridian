<#if !entries?has_content>
	<#if themeDisplay.isSignedIn()>
		<div class="alert alert-info">
			<@liferay.language key="there-are-no-menu-items-to-display" />
		</div>
	</#if>
<#else>
	<#assign
		portletDisplay = themeDisplay.getPortletDisplay()
		menubarId = "menubar_" + portletDisplay.getId()
	/>

	<nav class="menubar menubar-primary" id="${menubarId}">
		<ul aria-label="<@liferay.language key="site-pages" />" aria-orientation="vertical" class="nav nav-nested" role="menubar">
			<@buildNavigation
				displayDepth=displayDepth
				navItemLevel=1
				navItems=entries
			/>
		</ul>
	</nav>
</#if>

<#macro buildNavigation
	displayDepth
	navItemLevel
	navItems
>
	<#if navItems?has_content && ((displayDepth == 0) || (navItemLevel lte displayDepth))>
		<#list navItems as navItem>
			<#assign showChildrenNavItems = navItem.hasBrowsableChildren() && ((displayDepth == 0) || (navItemLevel lt displayDepth)) />

			<#if navItem.isBrowsable() || showChildrenNavItems>
				<#assign navLinkCSSClass = "nav-link" />

				<#if navItem.isChildSelected() || navItem.isSelected()>
					<#assign navLinkCSSClass = navLinkCSSClass + " active" />
				</#if>

				<li class="nav-item" role="none">
					<#if navItem.isBrowsable()>
						<a class="${navLinkCSSClass}" href="${navItem.getRegularURL()!}" ${navItem.getTarget()}>
							<@labelWithIcon navItem=navItem />
						</a>
					<#elseif showChildrenNavItems>
						<#assign
							ariaExpanded = "false"
							id = "navChildren" + navItem.getLayoutId()
							navLinkCSSClass = "btn btn-unstyled collapse-icon nav-link"
							navStackedCSSClass = "nav nav-stacked collapse"
						/>

						<#if navItem.isChildSelected()>
							<#assign
								ariaExpanded = "true"
								navStackedCSSClass = navStackedCSSClass + " show"
							/>
						<#else>
							<#assign navLinkCSSClass = navLinkCSSClass + " collapsed" />
						</#if>

						<button
							aria-controls="${id}"
							aria-expanded="${ariaExpanded}"
							class="${navLinkCSSClass}"
							data-target="#${id}"
							data-toggle="liferay-collapse"
							role="menuitem"
							type="button"
						>
							<@labelWithIcon navItem=navItem />

							<span class="collapse-icon-closed"><@clay.icon symbol="angle-right" /></span>
							<span class="collapse-icon-open"><@clay.icon symbol="angle-down" /></span>
						</button>

						<ul class="${navStackedCSSClass}" id="${id}" role="menu">
							<@buildNavigation
								displayDepth=displayDepth
								navItemLevel=(navItemLevel + 1)
								navItems=navItem.getChildren()
							/>
						</ul>
					</#if>
				</li>
			</#if>
		</#list>
	</#if>
</#macro>

<#macro labelWithIcon navItem>
	<#assign icon = (navItem.getDisplayIcon??)?then(navItem.getDisplayIcon(), "") />

	<#if icon?has_content>
		<span class="inline-item inline-item-before">
			<@clay.icon symbol="${icon}" />
		</span>
	</#if>

	${navItem.getName()}
</#macro>
