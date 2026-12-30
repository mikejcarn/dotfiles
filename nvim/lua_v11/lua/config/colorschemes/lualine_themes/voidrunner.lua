local colors = {
	black = "#08040F",
	white = "#EDE6FF",
	red = "#FF3D5E",
	green = "#3DFFA0",
	blue = "#4D8CFF",
	yellow = "#FFD23D",
	gray = "#463A66",
	darkgray = "#1E1633",
	lightgray = "#8B7FBF",
	inactivegray = "#5C4E80",
	purple = "#B34DFF",
	pink = "#FF4DD2",
	cyan = "#2FE0FF",
}

return {
	normal = {
		a = { bg = colors.pink, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.pink },
		c = { bg = colors.black, fg = colors.pink },
	},
	insert = {
		a = { bg = colors.cyan, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.cyan },
		c = { bg = colors.black, fg = colors.cyan },
	},
	visual = {
		a = { bg = colors.purple, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.purple },
		c = { bg = colors.black, fg = colors.purple },
	},
	replace = {
		a = { bg = colors.red, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.red },
		c = { bg = colors.black, fg = colors.red },
	},
	command = {
		a = { bg = colors.yellow, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.yellow },
		c = { bg = colors.black, fg = colors.yellow },
	},
	inactive = {
		a = { bg = colors.black, fg = colors.gray, gui = "bold" },
		b = { bg = colors.darkgray, fg = colors.gray },
		c = { bg = colors.black, fg = colors.gray },
	},
}
