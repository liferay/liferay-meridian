<#if searchResultsPortletDisplayContext.getKeywords()?has_content>
	<div class="c-mb-4 search-total-label">
		<#if searchContainer.getTotal() == 1>
			${languageUtil.format(locale, "x-result-for-x", [searchContainer.getTotal(), "<strong>" + htmlUtil.escape(searchResultsPortletDisplayContext.getKeywords()) + "</strong>"], false)}
		<#else>
			${languageUtil.format(locale, "x-results-for-x", [searchContainer.getTotal(), "<strong>" + htmlUtil.escape(searchResultsPortletDisplayContext.getKeywords()) + "</strong>"], false)}
		</#if>
	</div>
</#if>

<div class="display-card">
	<ul class="card-list list-unstyled">
		<#if entries?has_content>
			<#list entries as entry>
				<li class="card-list-item card-list-item-asset">
					<div class="card card-horizontal file-card card-flush">
						<div class="card-row align-items-center c-gapx-3">
							<div class="flex-shrink-0" style="width: 33%">
								<div class="aspect-ratio aspect-ratio-3-to-2 card-item-first">
									<#if entry.isThumbnailVisible()>
										<img alt="${htmlUtil.escape(entry.getTitle())}" class="aspect-ratio-item aspect-ratio-item-flush aspect-ratio-item-vertical-flush aspect-ratio-item-center-middle object-fit-cover" src="${entry.getThumbnailURLString()}" />
									<#elseif entry.isUserPortraitVisible() && stringUtil.equals(entry.getClassName(), userClassName)>
										<div class="user-card">
											<div class="aspect-ratio-item-center-middle card-type-asset-icon">
													<span class="sticker sticker-primary">
														<span class="sticker-overlay">
															<img alt="${htmlUtil.escape(entry.getTitle())}" class="img-fluid" src="${entry.getUserPortraitURLString()}" />
														</span>
													</span>
											</div>
										</div>
									<#else>
										<div class="user-card">
											<div class="aspect-ratio-item-center-middle card-type-asset-icon">
													<span class="sticker sticker-primary">
														<span class="sticker-overlay">
															<@clay.icon symbol="${(entry.isIconVisible())?then(entry.getIconId(),'web-content')}" />
														</span>
													</span>
											</div>
										</div>
									</#if>
								</div>
							</div>
							<div class="autofit-col-expand">
								<div class="card-body">
									<div class="card-row">
										<div class="autofit-col autofit-col-expand">
											<section class="autofit-section">
												<#if entry.isCreationDateVisible()>
													<#setting locale="${locale}" />
													<#assign creationDate = entry.getCreationDateString()?date("MMM d, yy, h:mm a") />

													<p class="card-subtitle">
														<span class="text-truncate-inline">
															<span class="text-truncate">
																${creationDate?string.long}
															</span>
														</span>
													</p>
												</#if>

												<h3 class="card-title">
													<a class="d-inline-grid" href="${entry.getViewURL()}">
														<span class="line-clamp-2">${entry.getHighlightedTitle()}</span>
													</a>
												</h3>

												<#if entry.isContentVisible()>
													<p class="card-text">
														${entry.getContent()}
													</p>
												</#if>

												<#if entry.isAssetCategoriesOrTagsVisible()>
													<div class="c-mt-2 search-document-tags">
														<@liferay_asset["asset-tags-summary"]
															className=entry.getClassName()
															classPK=entry.getClassPK()
															paramName=entry.getFieldAssetTagNames()
														/>
														<@liferay_asset["asset-categories-summary"]
															className=entry.getClassName()
															classPK=entry.getClassPK()
															displayStyle="simple-category"
															paramName=entry.getFieldAssetCategoryIds()
														/>
													</div>
												</#if>
											</section>
										</div>

										<#if entry.isAssetRendererURLDownloadVisible()>
											<div class="autofit-col c-mr-n2">
												<span
													class="lfr-portal-tooltip"
													title="${languageUtil.format(locale, 'download-x', ['(' + languageUtil.formatStorageSize(entry.getAssetRendererDownloadSize(), locale) + ')'])}"
												>
													<@clay.link
														aria\-label="${languageUtil.format(locale, 'download-x', [entry.getTitle()])}"
														cssClass="link-monospaced link-outline link-outline-borderless link-outline-secondary"
														displayType="secondary"
														href="${entry.getAssetRendererURLDownload()}"
													>
														<@clay.icon symbol="download" />
													</@clay.link>
												</span>
											</div>
										</#if>
									</div>
								</div>
							</div>
						</div>
					</div>
				</li>
			</#list>
		</#if>
	</ul>
</div>
