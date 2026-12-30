local colors = {
	black = "#000000",
	white = "#E0E0E0",
	red = "#C4302B",
	green = "#7A9C7E",
	blue = "#5C88B0",
	yellow = "#C2A25C",
	gray = "#454F5B",
	darkgray = "#1B2129",
	lightgray = "#8A94A0",
	inactivegray = "#3A434D",
	purple = "#7C8CA8",
}

return {
	normal = {
		a = { bg = colors.red, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.red },
		c = { bg = colors.black, fg = colors.white },
	},
	insert = {
		a = { bg = colors.blue, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.blue },
		c = { bg = colors.black, fg = colors.white },
	},
	visual = {
		a = { bg = colors.purple, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.purple },
		c = { bg = colors.black, fg = colors.white },
	},
	replace = {
		a = { bg = colors.yellow, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.yellow },
		c = { bg = colors.black, fg = colors.white },
	},
	command = {
		a = { bg = colors.green, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.green },
		c = { bg = colors.black, fg = colors.white },
	},
	inactive = {
		a = { bg = colors.black, fg = colors.gray, gui = "bold" },
		b = { bg = colors.darkgray, fg = colors.gray },
		c = { bg = colors.black, fg = colors.gray },
	},
}
