const popover = fragmentElement.querySelector('.spotlight-search-popover');

function handleClick(event) {
	const searchBarSuggestions = document.querySelector('.search-bar-suggestions-dropdown-menu.show');

	if (!popover.contains(event.target) && !searchBarSuggestions?.contains(event.target)) {
		popover.hidePopover();
	}
}

function handleKeydown(event) {
	if (event.key === 'Escape') {
		popover.hidePopover();
	}
}

popover.addEventListener('toggle', (event) => {
	if (event.newState === 'open') {
		document.addEventListener('click', handleClick);
		document.addEventListener('keydown', handleKeydown);
	}
	else {
		const searchInput = popover.querySelector('.search-bar-keywords-input');

		searchInput.value = '';
		document.removeEventListener('click', handleClick);
		document.removeEventListener('keydown', handleKeydown);
	}
});
