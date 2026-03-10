<#if searchResultsPortletDisplayContext.getKeywords()?has_content>
	<div class="c-mb-4 search-total-label">
		<#if searchContainer.getTotal() == 1>
			${languageUtil.format(locale, "x-result-for-x", [searchContainer.getTotal(), "<strong>" + htmlUtil.escape(searchResultsPortletDisplayContext.getKeywords()) + "</strong>"], false)}
		<#else>
			${languageUtil.format(locale, "x-results-for-x", [searchContainer.getTotal(), "<strong>" + htmlUtil.escape(searchResultsPortletDisplayContext.getKeywords()) + "</strong>"], false)}
		</#if>
	</div>
</#if>

<div class="display-list">
	<ul class="list-group list-group-flush" id="search-results-display-list">
		<#if entries?has_content>
			<#list entries as entry>
				<li class="list-group-item list-group-item-flex">
					<#if entry.getModelResource() == "Document">
						<#assign document = restClient.get("/headless-delivery/v1.0/documents/${entry.getClassPK()}?fields=fileExtension") />

						<#if document?is_hash>
							<div class="autofit-col">
								<span class="file-icon" data-type="${document.fileExtension}"></span>
							</div>
						</#if>
					</#if>
					<div class="autofit-col autofit-col-expand">
						<section class="autofit-section">
							<div class="c-mt-0 list-group-title">
								<a href="${entry.getViewURL()}">
									${entry.getHighlightedTitle()}
								</a>
							</div>

							<div class="search-results-metadata">
								<#if entry.isContentVisible()>
									<p class="list-group-text">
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

								<#if entry.isDocumentFormVisible()>
									<div class="expand-details">
										<span class="list-group-text text-2">
											<a href="javascript:void(0);" role="button">
												<@liferay.language key="details" />...
											</a>
										</span>
									</div>

									<div class="hide search-results-list table-details table-responsive">
										<table class="table table-head-bordered table-hover table-sm table-striped">
											<thead>
												<tr>
													<th class="table-cell-expand-smaller table-cell-text-end">
														<@liferay.language key="key" />
													</th>
													<th class="table-cell-expand">
														<@liferay.language key="value" />
													</th>
												</tr>
											</thead>

											<tbody>
												<#list entry.getDocumentFormFieldDisplayContexts() as fieldDisplayContext>
													<tr>
														<td class="table-cell-expand-smaller table-cell-text-end table-details-content">
															<strong>${htmlUtil.escape(fieldDisplayContext.getName())}</strong>
														</td>
														<td class="table-cell-expand table-details-content">
															<code>
																${fieldDisplayContext.getValuesToString()}
															</code>
														</td>
													</tr>
												</#list>
											</tbody>
										</table>
									</div>
								</#if>
							</div>
						</section>
					</div>
				</li>
			</#list>
		</#if>
	</ul>
</div>

<@liferay_aui.script use="aui-base">
	A.one('#search-results-display-list').delegate(
		'click',
		function(event) {
			var currentTarget = event.currentTarget;

			currentTarget.siblings('.search-results-list').toggleClass('hide');
		},
		'.expand-details'
	);
</@liferay_aui.script>
