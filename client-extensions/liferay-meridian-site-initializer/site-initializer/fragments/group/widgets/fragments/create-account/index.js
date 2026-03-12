import {Provider} from '@clayui/core';
import Button from '@clayui/button';
import Form, {ClayInput} from '@clayui/form';
import Icon from '@clayui/icon';
import {getIn, useFormik} from 'https://esm.sh/formik?external=react';
import {object, setLocale, string} from 'https://esm.sh/yup';
import React, {useState} from 'react';
import {createRoot} from 'react-dom/client';

setLocale({
	mixed: {
		required: Liferay.Language.get('this-field-is-required'),
	},
	string: {
		email: Liferay.Language.get('please-enter-a-valid-email-address'),
		min: ({ min }) => Liferay.Util.sub(
			Liferay.Language.get('must-be-at-least-x-characters-long'), min
		),
	},
});

const validationSchema = object({
	givenName: string().required(),
	familyName: string().required(),
	emailAddress: string().required().email(),
	password: string()
		.required()
		.min(8)
		.matches(/[a-z]/, Liferay.Util.sub(
			Liferay.Language.get('that-password-must-contain-at-least-x-lowercase-characters'), 1
		))
		.matches(/[A-Z]/, Liferay.Util.sub(
			Liferay.Language.get('that-password-must-contain-at-least-x-uppercase-characters'), 1
		))
		.matches(/[0-9]/, Liferay.Util.sub(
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
	value,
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
			{
				htmlFor: inputId
			},
			label
		),
		type === 'password' ? React.createElement(
			ClayInput.Group,
			{
				className: 'input-group-password',
			},
			React.createElement(
				ClayInput.GroupItem,
				null,
				React.createElement(
					ClayInput, {
						...restProps,
						id: inputId,
						insetAfter: true,
						name,
						type: showPassword ? 'text' : 'password',
						value,
					},
				),
				React.createElement(
					ClayInput.GroupInsetItem,
					{
						after: true,
					},
					React.createElement(
						Button,
						{
							'aria-label': showPassword ? Liferay.Language.get('hide-password') : Liferay.Language.get('show-password'),
							displayType: 'unstyled',
							onClick: () => setShowPassword(prev => !prev),
						},
						React.createElement(
							'span',
							{
								className: 'input-text-label',
							},
							React.createElement(
								Icon,
								{
									symbol: 'hidden',
								},
							),
						),
						React.createElement(
							'span',
							{
								className: 'input-password-label',
							},
							React.createElement(
								Icon,
								{
									symbol: 'view',
								},
							),
						),
					),
				),
			),
		) : React.createElement(
			ClayInput, {
				...restProps,
				id: inputId,
				name,
				type,
				value,
			},
		),
		error && React.createElement(
			Form.FeedbackGroup,
			null,
			React.createElement(
				Form.FeedbackItem,
				null,
				error
			),
		),
		text && React.createElement(
			Form.Text,
			null,
			text
		),
	);
};

function main() {
	const formik = useFormik({
		initialValues: {
			givenName: '',
			familyName: '',
			emailAddress: '',
			password: '',
		},
		onSubmit: (values, actions) => {
			Liferay.Util.fetch(`/o/headless-admin-user/v1.0/user-accounts`, {
				body: JSON.stringify({
					...values,
					alternateName: values.givenName,
				}),
				headers: {
					'Content-Type': 'application/json',
				},
				method: 'POST',
			})
				.then(async (response) => {
					if (response.ok) {
						Liferay.Util.openToast({
							message: Liferay.Language.get('account-created-successfully'),
							type: 'success',
						});

						Liferay.Util.navigate(Liferay.ThemeDisplay.getCanonicalURL())
					}
					else {
						const error = await response.json();

						Liferay.Util.openToast({
							message: error.title,
							title: error.status,
							type: 'danger',
						});
					}
				})
				.finally(() => {
					actions.setSubmitting(false);
				});
		},
		validationSchema: validationSchema,
   });

   const hasError = (key) => getIn(formik.touched, key) && getIn(formik.errors, key);

	return React.createElement(
		Provider,
		{
			spritemap: Liferay.Icons.spritemap,
		},
		React.createElement(
			Form,
			{
				onSubmit: formik.handleSubmit,
			},
			React.createElement(
				'div',
				{
					className: 'form-group-autofit',
				},
				React.createElement(
					Input,
					{
						error: hasError('givenName'),
						label: Liferay.Language.get('first-name'),
						name: 'givenName',
						onBlur: formik.handleBlur,
						onChange: formik.handleChange,
						value: formik.values.givenName,
						wrapperClassName: 'form-group-item',
					},
				),
				React.createElement(
					Input,
					{
						error: hasError('familyName'),
						label: Liferay.Language.get('last-name'),
						name: 'familyName',
						onBlur: formik.handleBlur,
						onChange: formik.handleChange,
						value: formik.values.familyName,
						wrapperClassName: 'form-group-item',
					},
				)
			),
			React.createElement(
				Input,
				{
					autocomplete: 'off',
					error: hasError('emailAddress'),
					label: Liferay.Language.get('email'),
					name: 'emailAddress',
					onBlur: formik.handleBlur,
					onChange: formik.handleChange,
					value: formik.values.emailAddress,
				},
			),
			React.createElement(
				Input,
				{
					autocomplete: 'off',
					error: hasError('password'),
					label: Liferay.Language.get('password'),
					name: 'password',
					text: React.createElement(
						'ul',
						{
							className: 'pl-3',
						},
						React.createElement(
							'li',
							null,
							Liferay.Language.get('must-be-at-least-8-characters')
						),
						React.createElement(
							'li',
							null,
							Liferay.Language.get('mix-of-uppercase-and-lowercase')
						),
						React.createElement(
							'li',
							null,
							Liferay.Language.get('contain-at-least-1-number'),
						),
					),
					type: 'password',
					onBlur: formik.handleBlur,
					onChange: formik.handleChange,
					value: formik.values.password,
				},
			),
			React.createElement(
				Button,
				{
					disabled: formik.isSubmitting,
					block: true,
					type: 'submit',
				},
				Liferay.Language.get('create-account')
			)
		),
	);
}

const root = createRoot(
	fragmentElement.querySelector('.create-account-widget')
);

root.render(React.createElement(main));
