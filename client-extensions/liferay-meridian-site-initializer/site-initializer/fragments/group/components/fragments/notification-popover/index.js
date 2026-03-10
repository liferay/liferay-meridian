import Badge from '@clayui/badge';
import {ClayButtonWithIcon} from '@clayui/button';
import Icon from '@clayui/icon';
import {Provider} from '@clayui/core';
import List from '@clayui/list';
import React, {useEffect, useMemo, useState} from 'react';
import {createRoot} from 'react-dom/client';

function main() {
	const [notifications, setNotificatons] = useState([]);

	const popoverId = 'notifications_' + fragmentNamespace;

	const notificationListItems = React.createElement(
		List,
		{
			className: 'list-group-notification mb-0 rounded-0',
			showQuickActionsOnHover: false,
		},
		notifications.map((notification) =>
			React.createElement(
				List.Item,
				{
					className: 'list-group-item-primary rounded-0',
					flex: true,
					key: notification.id,
				},
				React.createElement(
					List.ItemField,
					{
						expand: true,
					},
					React.createElement(
						'div',
						null,
						notification.message,
					),
					React.createElement(
						'div',
						{
							className: 'list-group-text text-2 mt-1',
						},
						new Intl.DateTimeFormat(
							Liferay.ThemeDisplay.getBCP47LanguageId(), {
								dateStyle: 'short',
								timeStyle: 'short',
							}
						).format(new Date(notification.dateCreated)),
					),
				),
				React.createElement(
					List.ItemField,
					{
						className: 'autofit-padded-no-gutters-x',
					},
					React.createElement(
						ClayButtonWithIcon,
						{
							'aria-label': Liferay.Language.get('mark-as-read'),
							className: 'component-action',
							displayType: 'unstyled',
							onClick: () => handleClick(notification),
							size: 'xs',
							symbol: 'envelope-open',
							title: Liferay.Language.get('mark-as-read'),
						}
					),
				),
			)
		),
	);

	const notificationDropdownItems = React.createElement(
		'ul',
		{
			className: 'list-unstyled m-0 text-sm',
			showQuickActionsOnHover: false,
		},
		notifications.map((notification, index) =>
			React.createElement(
				'li',
				{
					className: 'dropdown-item-text',
					key: notification.id,
				},
				React.createElement(
					'div',
					{
						className: 'autofit-row',
					},
					React.createElement(
						'div',
						{
							className: 'autofit-col autofit-col-expand',
						},
						React.createElement(
							'div',
							{
								className: 'autofit-section line-clamp-2',
							},
							notification.message
						),

					),
					React.createElement(
						'div',
						{
							className: 'autofit-col',
						},
						React.createElement(
							ClayButtonWithIcon,
							{
								'aria-label': Liferay.Language.get('mark-as-read'),
								className: 'component-action',
								displayType: 'unstyled',
								onClick: () => handleClick(notification),
								size: 'xs',
								symbol: 'envelope-open',
								title: Liferay.Language.get('mark-as-read'),
							}
						),
					),
				)
			)
		),
	);

	const handleClick = (notification) => {
		Liferay.Util.fetch(notification.actions['mark-read'].href, {
			method: notification.actions['mark-read'].method,
		})
			.then(async (response) => {
				if (response.ok) {
					const filteredNotifications = notifications.filter(item => item.id !== notification.id);

					setNotificatons(filteredNotifications);

					Liferay.Util.openToast({
						message: Liferay.Language.get('notification-was-marked-as-read-successfully'),
						type: 'success',
					});
				}
				else {
					Liferay.Util.openToast({
						message: Liferay.Language.get('an-error-occurred'),
						type: 'danger',
					});
				}
			});
	}

	const notificationsCount = useMemo(() => notifications.length, [notifications]);

	const offsetProp = useMemo(() => {
		const firstPositionArea = configuration.positionArea.split(' ')[0];
		let insetArea;

		if (firstPositionArea.endsWith('-start')) {
			insetArea = firstPositionArea.replace('-start', '-end');
		}
		else if (firstPositionArea.endsWith('-end')) {
			insetArea = firstPositionArea.replace('-end', '-start');
		}

		const camelCaseProp = `inset-${insetArea}`.replace(/-([a-z])/g, (x, up) => up.toUpperCase());

		return camelCaseProp;
	}, [configuration.positionArea]);

	const notificationItems = useMemo(() => {
		switch (configuration.contentDisplay) {
			case 'panel':
				return notificationListItems;
			case 'dropdown-menu':
				return notificationDropdownItems;
			default:
				return notificationListItems;
		}
	}, [configuration.contentDisplay, notifications]);

	useEffect(() => {
		Liferay.Util.fetch(`/o/headless-user-notification/v1.0/my-user-notifications?filter=read eq false&pageSize=5`)
			.then((response) => response.json())
			.then((response) => setNotificatons(response.items))
			.catch(console.error);
	}, []);

	return React.createElement(
		Provider,
		{
			spritemap: Liferay.Icons.spritemap,
		},
		React.createElement(
			'button',
			{
				'aria-label': notificationsCount > 0 ? `${notificationsCount} ${Liferay.Language.get('new-notification')}` : Liferay.Language.get('notifications'),
				className: `component-action component-action-${configuration.buttonSize} position-relative overflow-visible`,
				popovertarget: `${popoverId}`,
				style: {
					anchorName: `--${popoverId}`,
				}
			},
			React.createElement(
				Icon,
				{
					className: 'text-6',
					symbol: 'bell-on',
				}
			),
			(notificationsCount > 0 &&
				React.createElement(
					Badge,
					{
						displayType: 'danger',
						label: notificationsCount,
					}
				)
			),
		),
		React.createElement(
			'div',
			{
				className: `notifications-popover content-display-${configuration.contentDisplay}`,
				id: `${popoverId}`,
				popover: '',
				style: {
					[offsetProp]: configuration.offset,
					positionAnchor: `--${popoverId}`,
					positionArea: configuration.positionArea,
					width: configuration.width,
				},
			},
			React.createElement(
				'div',
				{
					className: 'd-flex align-items-center justify-content-between p-3 border-bottom',
				},
				React.createElement(
					'h6',
					{
						className: 'mb-0',
					},
					Liferay.Language.get('notifications'),
				),
				React.createElement(
					'a',
					{
						className: 'text-sm',
						href: `/manage?p_p_id=com_liferay_notifications_web_portlet_NotificationsPortlet&p_l_back_url=${encodeURIComponent(window.location.href)}`,
					},
					Liferay.Language.get('view-all'),
				),
			),
			React.createElement(
				'div',
				{
					className: 'notification-popover-fragment__content',
				},
				(notificationsCount > 0 ? (
					notificationItems
				) : (
					React.createElement(
						'div',
						{
							className: 'd-flex flex-column align-items-center c-gapy-2 p-4 text-secondary',
						},
						React.createElement(
							Icon,
							{
								className: 'text-11',
								symbol: 'bell-on',
							}
						),
						React.createElement(
							'span',
							{
								className: 'text-sm',
							},
							Liferay.Language.get('you-do-not-have-any-notifications')
						)
					)
				))
			),
		),
	);
};

if (Liferay.ThemeDisplay.isSignedIn()) {
	const root = createRoot(
		fragmentElement.querySelector('.notification-popover-fragment')
	);

	root.render(React.createElement(main));
}
