<#include "${templatesPath}/NAVIGATION-MACRO-FTL" />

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
		<ul aria-label="<@liferay.language key="site-pages" />" class="nav nav-unstyled navbar-site" role="menubar">
			<#assign navItems = entries />

			<#list navItems as navItem>
				<#assign
					displayIcon = navItem.getDisplayIcon()
					showChildrenNavItems = (displayDepth != 1) && navItem.hasBrowsableChildren()
				/>

				<#if navItem.isBrowsable() || showChildrenNavItems>
					<#assign
						navItemAttrHasPopup = ""
						navItemCaret = ""
						navItemCssClass = "nav-item"
						navItemHrefLink = ""
						navItemLinkCssClass = "nav-link"
					/>

					<#if showChildrenNavItems>
						<#assign navItemAttrHasPopup = "aria-haspopup='true'" />

						<#assign navItemCaret>
							<span class="lfr-nav-child-toggle inline-item-after">
								<@clay.icon symbol="angle-down" />
							</span>
						</#assign>

						<#assign
							navItemCssClass = "${navItemCssClass} dropdown"
							navItemLinkCssClass = "${navItemLinkCssClass} dropdown-toggle"
						/>
					</#if>

					<#if navItem.isBrowsable()>
						<#assign navItemHrefLink = "href='${navItem.getURL()}'" />
					</#if>

					<#if navItem.isChildSelected() || navItem.isSelected()>
						<#assign navItemCssClass = "${navItemCssClass} active" />
					</#if>

					<li class="${navItemCssClass}" id="layout_${portletDisplay.getId()}_${portletDisplay.getId()}_${navItem.getLayoutId()}" role="presentation">
						<a ${navItemAttrHasPopup} class="${navItemLinkCssClass}" ${navItemHrefLink} ${navItem.getTarget()} role="menuitem">
							${navItem.getName()} ${navItemCaret}
						</a>

						<#if showChildrenNavItems>
							<ul aria-expanded="false" class="child-menu dropdown-menu" role="menu">
								<@buildChildrenNavItems
									displayDepth = displayDepth
									navItem = navItem
								/>
							</ul>
						</#if>
					</li>
				</#if>
			</#list>
		</ul>
	</nav>

	<@liferay_aui.script use="liferay-navigation-interaction">
		var navigation = A.one('#${navbarId}');

		Liferay.Data.NAV_INTERACTION_LIST_SELECTOR = '.navbar-site';
		Liferay.Data.NAV_LIST_SELECTOR = '.navbar-site';

		if (navigation) {
			navigation.plug(Liferay.NavigationInteraction);
		}
	</@>
</#if>
