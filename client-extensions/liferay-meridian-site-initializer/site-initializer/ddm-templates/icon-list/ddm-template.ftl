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
		<ul class="nav nav-unstyled navbar-site text-4 " role="menubar">
			<#assign navItems = entries />

			<#list navItems as navItem>
				<#assign icon = (navItem.getDisplayIcon??)?then(navItem.getDisplayIcon(), "") />

				<li class="nav-item" role="none">
					<#if icon?has_content>
						<a aria-label="${navItem.getName()}" class="nav-link nav-link-monospaced nav-link-xs" href="${navItem.getURL()}" ${navItem.getTarget()}>
							<@clay.icon symbol="${icon}" />
						</a>
					<#else>
						<a class="nav-link" href="${navItem.getURL()}" ${navItem.getTarget()}>${navItem.getName()}</a>
					</#if>
				</li>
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
