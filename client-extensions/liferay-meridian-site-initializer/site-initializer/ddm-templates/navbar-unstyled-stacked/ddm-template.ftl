<#if !entries?has_content>
	<#if themeDisplay.isSignedIn()>
		<div class="alert alert-info">
			<@liferay.language key="there-are-no-menu-items-to-display" />
		</div>
	</#if>
<#else>
	<#assign
		portletDisplay = themeDisplay.getPortletDisplay()
		navbarId = "navbar_" + portletDisplay.getId()
	/>

	<nav class="navbar-nav" id="${navbarId}">
		<ul aria-label="<@liferay.language key="site-pages" />" class="nav nav-unstyled nav-nested navbar-site" role="menubar">
			<#assign navItems = entries />

			<#list navItems as navItem>
				<#assign showChildrenNavItems = (displayDepth != 1) && navItem.hasBrowsableChildren() />

				<#if navItem.isBrowsable() || showChildrenNavItems>
					<#assign
						navItemCssClass = "nav-item d-block"
						navItemHrefLink = ""
					/>

					<#if navItem.isBrowsable()>
						<#assign navItemHrefLink = "href='${navItem.getURL()}'" />
					</#if>

					<#if navItem.isChildSelected() || navItem.isSelected()>
						<#assign navItemCssClass = "${navItemCssClass} active" />
					</#if>

					<li class="${navItemCssClass}" id="layout_${portletDisplay.getId()}_${portletDisplay.getId()}_${navItem.getLayoutId()}" role="presentation">
						<a class="nav-link" ${navItemHrefLink} ${navItem.getTarget()} role="menuitem">
							${navItem.getName()}
						</a>
						<#if showChildrenNavItems>
							<ul class="nav nav-unstyled nav-nested" role="menu">
								<@buildChildrenNavItems
									displayDepth=displayDepth
									navItem=navItem
								/>
							</ul>
						</#if>
					</li>
				</#if>
			</#list>
		</ul>
	</nav>

	<#macro buildChildrenNavItems
		displayDepth
		navItem
		navItemLevel=2
	>
		<#assign portletDisplay = themeDisplay.getPortletDisplay() />

		<ul class="nav nav-unstyled nav-nested mt-2" role="menu">
			<#list navItem.getChildren() as childNavigationItem>
				<#assign hasBrowsableChildren = childNavigationItem.hasBrowsableChildren() />

				<#if hasBrowsableChildren || childNavigationItem.isBrowsable()>
					<#assign navChildCssClass = "nav-item" />

					<#if !childNavigationItem.isChildSelected() && childNavigationItem.isSelected()>
						<#assign navChildCssClass = "active" />
					</#if>

					<li class="${navChildCssClass}" id="layout_${portletDisplay.getId()}_${childNavigationItem.getLayoutId()}" role="presentation">
						<#if childNavigationItem.isBrowsable()>
							<a class="nav-link" href="${childNavigationItem.getURL()}" ${childNavigationItem.getTarget()} role="menuitem">
								${childNavigationItem.getName()}
							</a>
						<#else>
							<span class="nav-link font-weight-semi-bold navigation-menu__submenu">${childNavigationItem.getName()}</span>
						</#if>
					</li>

					<#if hasBrowsableChildren && ((displayDepth == 0) || (navItemLevel < displayDepth))>
						<@buildChildrenNavItems
							displayDepth=displayDepth
							navItem=childNavigationItem
							navItemLevel=(navItemLevel + 1)
						/>
					</#if>
				</#if>
			</#list>
		</ul>
	</#macro>
</#if>
