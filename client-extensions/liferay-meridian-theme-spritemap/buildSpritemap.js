const fs = require('fs');
const {globSync} = require('glob');
const path = require('path');

const HEADER_REGEXP = /<!--(.*)-->/s;

async function buildSpritemap() {
	let spritemapContent = '';

	const claySpritemapPath = require.resolve(
		'@clayui/css/lib/images/icons/icons.svg'
	);

	const claySpritemapContent = fs.readFileSync(claySpritemapPath, 'utf8');

	spritemapContent = claySpritemapContent
		.replace('</svg>', '')
		.replace(/\n/gm, '')
		.replace(/\t/gm, '');

	const iconsReplaced = [];

	const svgFiles = globSync('./assets/**/*.svg', {
		ignore: 'node_modules/**',
	}).sort(
		(a, b) => a.localeCompare(b)
	).map(
		(file) => path.join(__dirname, file)
	);

	for (const svgFile of svgFiles) {
		let content = fs.readFileSync(svgFile, 'utf8');

		const fileName = path.basename(svgFile, '.svg');

		const svgAttributesExec = /<svg\s+([^>]+)>/gm.exec(content);

		let svgAttributes = svgAttributesExec ? svgAttributesExec[1] : '';

		svgAttributes = svgAttributes
			.replace(/id=".*"?/, '')
			.replace(/xmlns="http:\/\/www\.w3\.org\/2000\/svg"/gm, '');
		
		content = content
			.replace(HEADER_REGEXP, '')
			.replace(/<svg.*?>/gm, `<symbol id="${fileName}" ${svgAttributes}>`)
			.replace(/<\/svg/gm, '</symbol')
			.replace(/\n/gm, '')
			.replace(/\t/gm, '');

		const existingSymbolRegex = new RegExp(
			`<symbol\\b[^>]*\\bid="${fileName}".*?</symbol>`,
			'gm'
		);

		if (existingSymbolRegex.test(spritemapContent)) {
			spritemapContent = spritemapContent.replace(
				existingSymbolRegex,
				content
			);

			iconsReplaced.push(fileName);
		}
		else {
			spritemapContent += content;
		}
	}

	spritemapContent += '</svg>';

	if (!fs.existsSync('build/static')) {
		fs.mkdirSync('build/static', {recursive: true});
	}

	fs.writeFileSync('build/static/spritemap.svg', spritemapContent);
}

buildSpritemap();