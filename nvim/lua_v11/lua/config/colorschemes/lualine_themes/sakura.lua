local colors = {
	black = "#15191E",
	white = "#F2E9DC",
	red = "#C4423E",
	green = "#6E8F63",
	blue = "#5E7C99",
	yellow = "#D1AC5C",
	gray = "#4B5560",
	darkgray = "#1E242B",
	lightgray = "#8896A3",
	inactivegray = "#5A6673",
	pink = "#D9789C",
}

return {
	normal = {
		a = { bg = colors.pink, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.pink },
		c = { bg = colors.black, fg = colors.white },
	},
	insert = {
		a = { bg = colors.green, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.green },
		c = { bg = colors.black, fg = colors.white },
	},
	visual = {
		a = { bg = colors.red, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.red },
		c = { bg = colors.black, fg = colors.white },
	},
	replace = {
		a = { bg = colors.yellow, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.yellow },
		c = { bg = colors.black, fg = colors.white },
	},
	command = {
		a = { bg = colors.blue, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.blue },
		c = { bg = colors.black, fg = colors.white },
	},
	inactive = {
		a = { bg = colors.black, fg = colors.gray, gui = "bold" },
		b = { bg = colors.darkgray, fg = colors.gray },
		c = { bg = colors.black, fg = colors.gray },
	},
}
