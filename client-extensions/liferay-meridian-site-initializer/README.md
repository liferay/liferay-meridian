# 🌅 Liferay Meridian Site Initializer

This document describes the DDM templates and configuration options for all fragments available in the Liferay Meridian site initializer.

## 🧩 Fragments

The site initializer includes a collection of reusable fragments. Each fragment provides configurable options to customize appearance and behavior through the fragment's configuration panel in Liferay's page editor.

### 🎠 Carousels

#### <ins>Carousel Gallery</ins>
Displays a configurable carousel of images.

##### Configuration Options

###### General Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Number of Slides | Integer | 3 | Number of slides to display (min 1) |
| Height | Length | 500px | Height of the carousel |

###### Style Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Background Color | Color Picker | #000 | Carousel background color |

<br/>

#### <ins>Carousel List</ins>
Displays a list-based carousel of content items with scrollable navigation.

##### Configuration Options

###### General Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Number of Slides | Integer | 3 | Number of slides to display (min 1) |
| Slide Width | Length | 25ch | Width of each slide |
| Show Scroll Buttons | Checkbox | false | Enables navigation arrows |
| Scroll Buttons Position | Select | "inner" | Arrow placement. Options: Inner, Outer |
| Show Dot Navigation (markers) | Checkbox | false | Displays navigation dots |
| Auto Pages (Experimental) | Checkbox | false | Auto pagination |
| Carousel Height | Length | 20lh | Container height |
| Inert | Checkbox | false | Only active page focusable |
| Force Stop | Checkbox | false | Scroll one slide at a time |

<br/>

#### <ins>Carousel Slider</ins>
Provides a sliding carousel interface for content navigation.

##### Configuration Options

###### General Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Number of Slides | Integer | 3 | Number of slides to display (min 1) |
| Height | Length | 500px | Carousel height |

<br/>

#### <ins>Carousel Video</ins>
A carousel specifically designed for video content.

##### Configuration Options

###### General Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Number of Slides | Integer | 3 | Number of slides to display (min 1) |

<br/><br/>

### 🧱 Components

#### <ins>Alert</ins>
Displays contextual alert messages with various styles and options.

##### Configuration Options

###### General Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Display Type | Select | "info" | Alert style. Options: info, success, warning, danger |
| Variant | Select | "default" | Alert variant. Options: default, feedback, inline, stripe |
| Dismissible | Checkbox | false | Allows dismissal |

<br/>

#### <ins>Bento Grid</ins>
A flexible grid layout component for organizing content.

##### Configuration Options

###### General Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Number of Items | Integer | 4 | Number of grid items (min 1) |
| Content Display | Select | "1-2-1" | Layout pattern. Options: 1x2x1, 2x2, 2x3 |

<br/>

#### <ins>List Container</ins>
A list container component to display lists of users, tasks, or any other resource in your application.

##### Configuration Options

###### General Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Number of Items | Integer | 3 | Number of list items (min 1) |
| Content Display | Select | "list" | Display style. Options: List, Card, Card Outline |
| Show dividers | Checkbox | true | Show divider between each list item |

<br/>

#### <ins>Notification Popover</ins>
Displays notifications in a popover interface.

##### Configuration Options

###### General Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Content Display | Select | "panel" | Display style. Options: Panel, Dropdown Menu |
| Position Area | Select | "block-end span-inline-end" | Placement (bottom, left, right, top, etc.) |
| Offset | Length | 1rem | Distance from trigger |
| Width | Length | 24rem | Popover width |
| Button Size | Select | "sm" | Trigger button size. Options: normal, small |

<br/>

#### <ins>Site Identity</ins>
Displays site branding and identity elements.

##### Configuration Options

###### General Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Show Site Name | Checkbox | true | Toggle site name |

<br/>

#### <ins>Spotlight Search</ins>
Provides a search interface with spotlight functionality.

##### Configuration Options
*(No configuration options available)*

<br/>

#### <ins>Star Rating</ins>
A lightweight, accessible star rating UI

##### Configuration Options

###### General Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Data Rating | Text | 2.5 | Rating value |

<br/>

#### <ins>User Personal Bar</ins>
Shows user-specific information and actions.

##### Configuration Options

###### General Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Position Area | Select | "block-end span-inline-start" | Placement (bottom, left, right, top, etc.) |
| Offset | Length | 1rem | Distance from trigger |
| User Icon Sticker Size | Select | "nm" | Sticker size. Options: normal, small, large |

<br/><br/>

### 🦶 Footers

#### <ins>Footer Multi Column</ins>
A footer with multiple columns for organizing footer content.

##### Configuration Options

###### General Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Number of Columns | Integer | 4 | Number of columns to display (min 2, max 4) |

###### Style Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Theme | Select | "light" | Color scheme. Options: light, dark |
| Background Color | Color Picker | #FFFFFF | Footer background color |
| Color | Color Picker | var(--body-color) | Footer text color |

<br/>

#### <ins>Footer Simple Centered</ins>
A simple centered footer layout.

##### Configuration Options

###### Style Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Theme | Select | "light" | Color scheme. Options: light, dark |
| Background Color | Color Picker | #FFFFFF | Footer background color |
| Color | Color Picker | var(--body-color) | Footer text color |

<br/>

#### <ins>Footer Simple with Social Links</ins>
A basic footer including social media links.

##### Configuration Options

###### Style Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Theme | Select | "light" | Color scheme. Options: light, dark |
| Background Color | Color Picker | #FFFFFF | Footer background color |
| Color | Color Picker | var(--body-color) | Footer text color |

<br/><br/>

### 🎨 Hero Sections

Each hero fragment supports configurable container widths to adapt to different layouts.

| Option | Description |
|--------|-------------|
| fixed-width | Constrains the content to a fixed layout |
| fluid | Expands content across the full width |

#### Available variants:
- **Hero Split with Angled Image** — A hero section with split layout and angled image.
- **Hero Split with Image** — A hero section featuring a split layout with image.
- **Hero Split with Screenshot** — A hero section with split layout showcasing a screenshot.
- **Hero with Image Tiles** — A hero section incorporating image tiles.

<br/><br/>

### 🧭 Navigation

#### <ins>Navbar</ins>
A standard top navigation bar for primary site navigation.

##### Configuration Options
*(No configuration options available)*

<br/>

#### <ins>Sidebar</ins>
A vertical navigation component suitable for dashboards or documentation sites.

##### Configuration Options

###### Style Configuration

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Theme | Select | "light" | Color scheme. Options: light, dark |
| Background Color | Color Picker | #FFFFFF | Sidebar background color |

<br/><br/>

### 🧰 Widgets

#### <ins>Create Account</ins>
A custom user registration form designed to replace the default Liferay "Create Account" widget.

##### Configuration Options
*(No configuration options available)*

<br/><br/>
---
<br/>

## 📚 DDM Templates

The Liferay Meridian site initializer includes Dynamic Data Mapping (DDM) templates for customizing various widgets. These templates use FreeMarker (.ftl) files to render content in different layouts.

### Navigation Templates

These templates are used to display navigation items in various styles:

| Template | Description |
|----------|-------------|
| Dropdown List Menu | Displays a navigation menu with a dropdown list |
| Icon List | Displays a navigation menu with navigation items shown as icons |
| Vertical nav | Displays a vertical navigation menu |
| Bar unstyled stacked | Displays a navigation menu with an unstyled stacked navigation bar |
| Bar underline | Displays a navigation menu with an underline navigation bar |
| Bar unstyled | Displays a navigation menu with an unstyled navigation bar |

<br/>

### Search Results Templates

These templates control how search results are displayed:

| Template | Description |
|----------|-------------|
| Card Flush Layout | Display results with a grid of cards |
| List Flush Layout | Display results with a list |
| Horizontal Card Layout | Display results with a list of horizontal cards |

<br/>

### Language Selector Templates

These templates control how language selector is displayed:

| Template | Description |
|----------|-------------|
| Dropdown Menu | Displays a dropdown menu with each language's full name alongside its corresponding flag icon |
