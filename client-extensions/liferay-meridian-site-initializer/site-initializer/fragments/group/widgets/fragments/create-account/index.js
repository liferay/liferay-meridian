import {Provider} from '@clayui/core';
import Button from '@clayui/button';
import Form, {ClayInput} from '@clayui/form';
import Icon from '@clayui/icon';
import React, {useState} from 'react';
import {createRoot} from 'react-dom/client';

import {useForm} from 'https://esm.sh/react-hook-form?external=react';
import {z} from 'https://esm.sh/zod';
import {zodResolver} from 'https://esm.sh/@hookform/resolvers/zod?external=react';

// Zod schema
const validationSchema = z.object({
	givenName: z.string().trim().min(1, Liferay.Language.get('this-field-is-required')),
	familyName: z.string().trim().min(1, Liferay.Language.get('this-field-is-required')),
	emailAddress: z
		.string()
		.trim()
		.min(1, Liferay.Language.get('this-field-is-required'))
		.email(Liferay.Language.get('please-enter-a-valid-email-address')),
	password: z
		.string()
		.trim()
		.min(8, Liferay.Util.sub(
			Liferay.Language.get('must-be-at-least-x-characters-long'), 8
		))
		.regex(/[a-z]/, Liferay.Util.sub(
			Liferay.Language.get('that-password-must-contain-at-least-x-lowercase-characters'), 1
		))
		.regex(/[A-Z]/, Liferay.Util.sub(
			Liferay.Language.get('that-password-must-contain-at-least-x-uppercase-characters'), 1
		))
		.regex(/[0-9]/, Liferay.Util.sub(
			Liferay.Language.get('that-password-must-contain-at-least-x-numbers'), 1
		)),
});

const Input = ({
	error,
	id,
	label,
	name,
	text,
	type = 'text',
	register,
	wrapperClassName = '',
	...restProps
}) => {
	const [showPassword, setShowPassword] = useState(false);

	const inputId = id || `${fragmentNamespace}_${name}`;

	return React.createElement(
		'div',
		{
			className: `${wrapperClassName || 'form-group'} ${error ? 'has-error' : ''}`
		},
		React.createElement(
			'label',
			{htmlFor: inputId},
			label
		),
		type === 'password'
			? React.createElement(
					ClayInput.Group,
					{className: 'input-group-password'},
					React.createElement(
						ClayInput.GroupItem,
						null,
						React.createElement(
							ClayInput,
							{
								...register(name),
								...restProps,
								id: inputId,
								insetAfter: true,
								name,
								type: showPassword ? 'text' : 'password',
							}
						),
						React.createElement(
							ClayInput.GroupInsetItem,
							{after: true},
							React.createElement(
								Button,
								{
									'aria-label': showPassword
										? Liferay.Language.get('hide-password')
										: Liferay.Language.get('show-password'),
									displayType: 'unstyled',
									onClick: () => setShowPassword(prev => !prev),
								},
								React.createElement('span', {className: 'input-text-label'},
									React.createElement(Icon, {symbol: 'hidden'})
								),
								React.createElement('span', {className: 'input-password-label'},
									React.createElement(Icon, {symbol: 'view'})
								)
							)
						)
					)
			  )
			: React.createElement(ClayInput, {
					...register(name),
					...restProps,
					id: inputId,
					name,
					type,
			  }),
		error &&
			React.createElement(
				Form.FeedbackGroup,
				null,
				React.createElement(Form.FeedbackItem, null, error.message)
			),
		text && React.createElement(Form.Text, null, text)
	);
};

function main() {
	const {
		register,
		handleSubmit,
		formState: {errors, isSubmitting},
	} = useForm({
		resolver: zodResolver(validationSchema),
		defaultValues: {
			givenName: '',
			familyName: '',
			emailAddress: '',
			password: '',
		},
		mode: 'onTouched',
	});

	const onSubmit = async (values) => {
		try {
			const response = await Liferay.Util.fetch(
				`/o/headless-admin-user/v1.0/user-accounts`,
				{
					body: JSON.stringify({
						...values,
						alternateName: values.givenName,
					}),
					headers: {'Content-Type': 'application/json'},
					method: 'POST',
				}
			);

			if (response.ok) {
				Liferay.Util.openToast({
					message: Liferay.Language.get('account-created-successfully'),
					type: 'success',
				});

				Liferay.Util.navigate(Liferay.ThemeDisplay.getCanonicalURL());
			} else {
				const error = await response.json();

				Liferay.Util.openToast({
					message: error.title,
					title: error.status,
					type: 'danger',
				});
			}
		} catch (e) {
			console.error(e);
		}
	};

	return React.createElement(
		Provider,
		{spritemap: Liferay.Icons.spritemap},
		React.createElement(
			Form,
			{onSubmit: handleSubmit(onSubmit)},
			React.createElement(
				'div',
				{className: 'form-group-autofit'},
				React.createElement(Input, {
					error: errors.givenName,
					label: Liferay.Language.get('first-name'),
					name: 'givenName',
					register,
					wrapperClassName: 'form-group-item',
				}),
				React.createElement(Input, {
					error: errors.familyName,
					label: Liferay.Language.get('last-name'),
					name: 'familyName',
					register,
					wrapperClassName: 'form-group-item',
				})
			),
			React.createElement(Input, {
				autocomplete: 'off',
				error: errors.emailAddress,
				label: Liferay.Language.get('email'),
				name: 'emailAddress',
				register,
			}),
			React.createElement(Input, {
				autocomplete: 'off',
				error: errors.password,
				label: Liferay.Language.get('password'),
				name: 'password',
				type: 'password',
				register,
				text: React.createElement(
					'ul',
					{className: 'pl-3'},
					React.createElement('li', null, Liferay.Language.get('must-be-at-least-8-characters')),
					React.createElement('li', null, Liferay.Language.get('mix-of-uppercase-and-lowercase')),
					React.createElement('li', null, Liferay.Language.get('contain-at-least-1-number'))
				),
			}),
			React.createElement(
				Button,
				{
					disabled: isSubmitting,
					block: true,
					type: 'submit',
				},
				Liferay.Language.get('create-account')
			)
		)
	);
}

const root = createRoot(
	fragmentElement.querySelector('.create-account-widget')
);

root.render(React.createElement(main));
