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
		navCssClass = "nav nav-stacked navbar-nav-expand navbar-site text-4"
		navItems = entries
	/>

	<#list navItems as navItem>
		<#assign icon = (navItem.getDisplayIcon??)?then(navItem.getDisplayIcon(), "") />

		<#if icon?has_content>
			<#assign navCssClass += " dropdown-menu-indicator-start" />
			<#break>
		</#if>
	</#list>

	<nav class="navbar-nav" id="${navbarId}">
		<ul class="${navCssClass}" role="menubar">
			<#list navItems as navItem>
				<li role="presentation">
					<#if navItem.isBrowsable()>
						<a class="dropdown-item <#if navItem.isSelected()>active</#if>" href="${navItem.getURL()}" ${navItem.getTarget()} role="menuitem">
							<@labelWithIcon navItem=navItem />
						</a>
					<#else>
						<span class="dropdown-item-text">
							${navItem.getName()}
						</span>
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

<#macro labelWithIcon navItem>
	<#assign icon = (navItem.getDisplayIcon??)?then(navItem.getDisplayIcon(), "") />

	<#if icon?has_content>
		<span class="dropdown-item-indicator-start">
			<@clay.icon symbol="${icon}" />
		</span>
	</#if>

	${navItem.getName()}
</#macro>
