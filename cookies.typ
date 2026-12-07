// --- Ingredient System -----------------------------------------------
#import "@preview/tiaoma:0.4.0"

#let ingredient-list = state("ingredient-list", ())

#let ing(qty, unit, name, note: none) = (
  qty: qty, unit: unit, name: name, note: note,
)

#let format-qty(n) = {
  if n == none { return "" }
  if n == 0 { return "0" }
  let whole = calc.floor(n)
  let frac = calc.round(n - whole, digits: 4)
  let frac-str = (
    if calc.abs(frac) < 0.01 { none }
    else if calc.abs(frac - 0.125) < 0.02 { "1/8" }
    else if calc.abs(frac - 0.167) < 0.02 { "1/6" }
    else if calc.abs(frac - 0.25) < 0.02 { "1/4" }
    else if calc.abs(frac - 0.333) < 0.02 { "1/3" }
    else if calc.abs(frac - 0.5) < 0.02 { "1/2" }
    else if calc.abs(frac - 0.667) < 0.02 { "2/3" }
    else if calc.abs(frac - 0.75) < 0.02 { "3/4" }
    else if calc.abs(frac - 0.833) < 0.02 { "5/6" }
    else if calc.abs(frac - 0.875) < 0.02 { "7/8" }
    else { none }
  )
  if frac-str == none and calc.abs(frac) < 0.01 { str(whole) }
  else if frac-str == none { str(calc.round(n, digits: 1)) }
  else if whole == 0 { frac-str }
  else { str(whole) + " " + frac-str }
}

#let pluralize(qty, unit) = {
  if unit == none { return none }
  if qty != none and qty > 1 {
    if unit == "cup" { return "cups" }
    if unit == "stick" { return "sticks" }
  }
  unit
}

#let format-ingredient(item) = {
  let qty-str = if item.qty != none { format-qty(item.qty) + " " } else { "" }
  let unit-str = if item.unit != none { pluralize(item.qty, item.unit) + " " } else { "" }
  let note-str = if item.note != none { ", " + item.note } else { "" }
  qty-str + unit-str + item.name + note-str
}

#let render-ingredients(items) = {
  for item in items {
    [- #format-ingredient(item)]
  }
}

// --- Category Mapping ------------------------------------------------

#let category-list = (
  ("butter", "Dairy & Refrigerated"),
  ("vegan butter", "Dairy & Refrigerated"),
  ("large eggs", "Dairy & Refrigerated"),
  ("milk", "Dairy & Refrigerated"),
  ("soy milk", "Dairy & Refrigerated"),
  ("cream cheese", "Dairy & Refrigerated"),
  ("eggnog", "Dairy & Refrigerated"),
  ("cream", "Dairy & Refrigerated"),
  ("granulated sugar", "Sugars"),
  ("cane sugar", "Sugars"),
  ("brown sugar", "Sugars"),
  ("dark brown sugar", "Sugars"),
  ("powdered sugar", "Sugars"),
  ("coarse sugar", "Sugars"),
  ("all-purpose flour", "Flour & Starch"),
  ("cornstarch", "Flour & Starch"),
  ("graham cracker crumbs", "Flour & Starch"),
  ("baking powder", "Leavening & Salt"),
  ("baking soda", "Leavening & Salt"),
  ("salt", "Leavening & Salt"),
  ("kosher salt", "Leavening & Salt"),
  ("sea salt", "Leavening & Salt"),
  ("flaky salt", "Leavening & Salt"),
  ("cream of tartar", "Leavening & Salt"),
  ("vanilla extract", "Extracts & Spices"),
  ("peppermint extract", "Extracts & Spices"),
  ("ground ginger", "Extracts & Spices"),
  ("cinnamon", "Extracts & Spices"),
  ("ground cloves", "Extracts & Spices"),
  ("nutmeg", "Extracts & Spices"),
  ("Nutella", "Chocolate & Candy"),
  ("dark cocoa powder", "Chocolate & Candy"),
  ("white chocolate", "Chocolate & Candy"),
  ("Hershey's Kisses", "Chocolate & Candy"),
  ("peppermint patties", "Chocolate & Candy"),
  ("crushed peppermint", "Chocolate & Candy"),
  ("chocolate chips", "Chocolate & Candy"),
  ("lemon zest", "Produce"),
  ("lemon juice", "Produce"),
  ("lime juice", "Produce"),
  ("lime zest", "Produce"),
  ("molasses", "Sugars"),
  ("maple syrup", "Sugars"),
  ("confectioners' sugar", "Sugars"),
  ("vegetable oil", "Oils & Fats"),
  ("vegetable shortening", "Oils & Fats"),
  ("peanut butter", "Oils & Fats"),
  ("canola oil", "Oils & Fats"),
  ("red food coloring", "Decorating"),
  ("green food coloring", "Decorating"),
  ("sprinkles", "Decorating"),
  ("red and white sprinkles", "Decorating"),
  ("potato chips", "Snacks"),
  ("pretzels", "Snacks"),
  ("cider vinegar", "Pantry"),
  ("chai tea bag", "Pantry"),
  ("walnuts", "Pantry"),
  ("almond flour", "Flour & Starch"),
  ("superfine brown rice flour", "Flour & Starch"),
  ("tapioca starch", "Flour & Starch"),
  ("bittersweet chocolate", "Chocolate & Candy"),
  ("cocoa powder", "Chocolate & Candy"),
  ("cardamon", "Extracts & Spices"),
  ("ground cloves", "Extracts & Spices"),
  ("fine sea salt", "Leavening & Salt"),
  ("heavy whipping cream", "Dairy & Refrigerated"),
  ("orange zest", "Produce"),
)

#let category-order = (
  "Dairy & Refrigerated",
  "Oils & Fats",
  "Sugars",
  "Flour & Starch",
  "Leavening & Salt",
  "Extracts & Spices",
  "Chocolate & Candy",
  "Decorating",
  "Produce",
  "Pantry",
  "Snacks",
  "Other",
)

#let get-category(name) = {
  let matches = category-list.filter(e => e.at(0) == name)
  if matches.len() > 0 { matches.at(0).at(1) } else { "Other" }
}

// --- Recipe Header Block --------------------------------------------
#let recipe-header(
  title,
  oven-temp,
  bake-time,
  chill-time: none,
  freeze-time: none,
  piping: none,
) = {
  let info = [
    *Oven:* #oven-temp
    *Bake:* #bake-time
    #if chill-time != none {
      box(
        fill: aqua,
        inset: 6pt,
        radius: 4pt,
        stroke: 0.5pt + blue,
      )[
        *😎 Chill:* #chill-time
      ]
    }
    #if freeze-time != none {
      box(
        fill: blue,
        inset: 6pt,
        radius: 4pt,
        stroke: 0.5pt + navy,
      )[
        *🧊 Freeze:* #freeze-time
      ]
    }
    #if piping != none {
      box(
        fill: silver,
        inset: 6pt,
        radius: 4pt,
        stroke: 0.5pt + gray,
      )[
        *⚗️ Piping*
      ]
    }
  ]

  align(
    center + top,
    columns(
      gutter: 4%,
      [
        = #title

        #colbreak()

        #info
      ]
    )
  )

  v(8pt)
  line(length: 100%)
  v(12pt)
}

// --- Recipe Environment ----------------------------------------------

#let recipe(
  title,
  oven-temp,
  bake-time,
  chill-time: none,
  freeze-time: none,
  piping: none,
  ingredients,
  steps
) = {
  ingredient-list.update(old => old + ingredients)

  recipe-header(
    title,
    oven-temp,
    bake-time,
    chill-time: chill-time,
    freeze-time: freeze-time,
    piping: piping
  )

  columns(
    gutter: 20pt,
    [
      == Ingredients
      #render-ingredients(ingredients)

      #colbreak()

      == Instructions
      #steps
    ]
  )
}

// --- Shopping Summary ------------------------------------------------

#let shopping = context {
  let all-items = ingredient-list.final()

  align(center)[
    = Cookie Day Shopping List
    _Combined ingredients for all recipes_
  ]
  v(8pt)
  line(length: 100%)
  v(12pt)

  let volume-set = ("tsp", "tbsp", "cup")

  let has-clean-frac(n) = {
    let frac = calc.round(n - calc.floor(n), digits: 4)
    (calc.abs(frac) < 0.01
      or calc.abs(frac - 0.125) < 0.02
      or calc.abs(frac - 0.167) < 0.02
      or calc.abs(frac - 0.25) < 0.02
      or calc.abs(frac - 0.333) < 0.02
      or calc.abs(frac - 0.5) < 0.02
      or calc.abs(frac - 0.667) < 0.02
      or calc.abs(frac - 0.75) < 0.02
      or calc.abs(frac - 0.875) < 0.02)
  }

  let all-names = all-items.map(i => i.name).dedup()
  let mixed-names = all-names.filter(name => {
    let vol-entries = all-items.filter(i => i.name == name and i.unit != none and i.unit in volume-set)
    let units = vol-entries.map(i => i.unit).dedup()
    units.len() > 1
  })

  let normalized = all-items.map(item => {
    if item.qty != none and item.name in mixed-names and item.unit != none and item.unit in volume-set {
      let factor = if item.unit == "tsp" { 1 } else if item.unit == "tbsp" { 3 } else { 48 }
      (qty: item.qty * factor, unit: "tsp", name: item.name, note: item.note)
    } else {
      item
    }
  })

  let make-key = (item) => item.name + "|" + if item.unit != none { item.unit } else { "" }
  let keys = normalized.map(make-key).dedup()

  let aggregated = keys.map(key => {
    let parts = key.split("|")
    let name = parts.at(0)
    let unit = if parts.at(1) == "" { none } else { parts.at(1) }
    let matching = normalized.filter(i => make-key(i) == key)
    let total = if matching.at(0).qty != none {
      matching.map(i => i.qty).fold(0, (a, b) => a + b)
    } else { none }
    (qty: total, unit: unit, name: name, note: none)
  })

  let final-items = aggregated.map(item => {
    if item.unit == "tsp" and item.qty != none and item.name in mixed-names {
      let cups = item.qty / 48
      if cups >= 1 and has-clean-frac(cups) {
        (qty: cups, unit: "cup", name: item.name, note: none)
      } else {
        let tbsp = item.qty / 3
        if tbsp >= 1 and has-clean-frac(tbsp) {
          (qty: tbsp, unit: "tbsp", name: item.name, note: none)
        } else {
          item
        }
      }
    } else {
      item
    }
  })

  columns(2, gutter: 24pt, {
    for (ci, cat) in category-order.enumerate() {
      let items = final-items.filter(i => get-category(i.name) == cat).sorted(key: i => i.name)
      if items.len() > 0 {
        [=== #cat]
        for item in items {
          [- #format-ingredient(item)]
        }
      }
      if ci == 3 { colbreak() }
    }
  })
}

// --- Recipe Definitions -----------------------------------------------

#let sugar = recipe(
  "Rolled Sugar Cookies",
  "400°F",
  "8 minutes",
  chill-time: "60 minutes",
  (
    ing(2, "cup", "granulated sugar"),
    ing(3, "stick", "butter", note: "softened"),
    ing(4, none, "large eggs"),
    ing(1, "tsp", "vanilla extract"),
    ing(5, "cup", "all-purpose flour"),
    ing(2, "tsp", "baking powder"),
    ing(1, "tsp", "salt"),
  ),
  [
    + Beat sugar and softened butter in a large bowl until smooth.
    + Beat in eggs and vanilla.
    + Mix remaining ingredients and fold into the mixture.
    + *Chill dough in fridge for 60 minutes.*
    + Dust a surface with flour:
      + Roll out dough to 1/4 inch thickness
      + Cut into shapes with cookie cutters
    + Place onto sheet.
    + Bake at 400°F for 6-8 minutes.
  ]
)

#let butter = recipe(
  "Butter Cookies",
  "350°F",
  "10 minutes",
  chill-time: "30 minutes",
  piping: true,
  (
    ing(1, "cup", "granulated sugar"),
    ing(2, "stick", "butter", note: "softened"),
    ing(1, none, "large eggs"),
    ing(2, "tsp", "vanilla extract"),
    ing(2, "cup", "all-purpose flour"),
    ing(1/2, "tsp", "salt"),
    ing(2, "tbsp", "milk"),
  ),
  [
    + Beat sugar and softened butter in a large bowl until light and fluffy.
    + Beat in eggs and vanilla.
    + Add in flour and salt, be careful not to overmix.
    + Add in milk on tbsp at a time until pipe-able
    + Place mixture into Piping Bag
    + Pipe small circles on to parchment-lined baking sheet.
    + *Chill whole sheet in fridge for 30 minutes.*
    + Bake at 350°F for 10 minutes or until golden brown.
  ]
)

#let blossom = recipe(
  "Peanut Butter Blossom Cookies",
  "375°F",
  "10 minutes",
  (
    ing(1/2, "cup", "granulated sugar"),
    ing(1/2, "cup", "brown sugar"),
    ing(1/2, "cup", "peanut butter"),
    ing(1, "stick", "butter", note: "softened"),
    ing(1, none, "large eggs"),
    ing(1 + 1/2, "cup", "all-purpose flour"),
    ing(3/4, "tsp", "baking soda"),
    ing(1/2, "tsp", "baking powder"),
    ing(36, none, "Hershey's Kisses"),
  ),
  [
    + Beat sugars, peanut butter,  butter , and egg in a large bowl.
    + Add in flour, baking soda, and baking powder.
    + Shape dough into bowls amd roll in additional granulated sugar.
    + Bake at 375°F for 8-10 minutes or until golden brown.
    + *Immediately press a Kiss in the center*
  ]
)

#let blondies = recipe(
  "Gingerbread Blondies",
  "350°F",
  "25-30 minutes",
  (
    ing(2, none, "large eggs"),
    ing(3, "tbsp", "molasses"),
    ing(1, "tsp", "vanilla extract"),
    ing(1 + 3/4, "cup", "brown sugar"),
    ing(1 + 1/3, "stick", "butter", note: "melted"),
    ing(2, "cup", "all-purpose flour"),
    ing(1/2, "tsp", "baking powder"),
    ing(2, "tsp", "ground ginger"),
    ing(1, "tsp", "cinnamon"),
    ing(1/4, "tsp", "ground cloves"),
    ing(3/4, "tsp", "kosher salt"),
    ing(2, "oz", "white chocolate"),
  ),
  [
    + Grease a 9X13 baking dish
    + Beat eggs in a large bowl.
    + Add molasses, vanilla, brown sugar, and melted butter. Mix until combined.
    + Add in flour, baking powder, ground ginger, cinnamon, cloves, and salt. Mix until there are no streaks of flour.
    + Bake at 350°F for 25-30 minutes.
    + Melt white chocolate (microwave??) and drizzle over bars. Allow chocolate to firm.
  ]
)



#let chaisnickerdoodle_cookie = recipe(
  "Chai Snickerdoodle Cookies",
  "350°F",
  "10-12 minutes",
  (
    ing(1/2, "cup", "canola oil"),
    ing(1, "cup", "granulated sugar"),
    ing(1/4, "cup", "maple syrup"),
    ing(3, "tbsp", "milk"),
    ing(2, "tsp", "vanilla extract"),
    ing(2, "cup", "all-purpose flour"),
    ing(1, "tsp", "baking soda"),
    ing(1/4, "tsp", "salt"),
    ing(1/2, "tsp", "cinnamon"),
  ),
  [
    + Fork oil, sugar, syrup, and milk in a large bowl*, until it ressembles applesauce*. Next mix in vanilla.
    + Sift in all remaining ingredients, stirring while adding them.
    + Roll the dough into walnut sized balls.
    + Press them into the sugar topping and flatten to roughly 2-inch discs.
    + Transfer to baking sheet sugar side up.
    + Bake at 350°F for 10-12 minutes, _they should be slightly browned on the bottoms._
  ]
)

#let chaisnickerdoodle_topping = recipe(
  "Sugar Topping",
  "Room Temp",
  "0 minutes",
  (
    ing(1/4, "cup", "granulated sugar"),
    ing(1/2, "tsp", "ground ginger"),
    ing(1 + 1/2, "tsp", "cardamon", note: "ground"),
    ing(1/2, "tsp", "cinnamon"),
    ing(1, "pinch", "ground cloves"),
  ),
  [
    + Stir all ingredients together and lay on plate for later use.
  ]
)

#let chaisnickerdoodle = {
  chaisnickerdoodle_cookie
  chaisnickerdoodle_topping
}

#let chococrinkle = recipe(
  "Chocolate Crinkle Cookies",
  "350°F",
  "10 minutes",
  chill-time: "120+ minutes",
  (
    ing(1 + 3/4, "cup", "all-purpose flour"),
    ing(3/4, "cup", "cocoa powder"),
    ing(1, "tsp", "baking powder"),
    ing(1, "tsp", "salt"),
    ing(3/4, "tsp", "baking soda"),
    ing(3, none, "large eggs"),
    ing(3/4, "cup", "granulated sugar"),
    ing(1/2, "cup", "brown sugar"),
    ing(1, "stick", "butter", note: "softened"),
    ing(0, "cup", "confectioners' sugar", note: "for rolling"),
  ),
  [
    + Whisk flour, cocoa powder,baking powder, salt and baking soda in a large bowl.
    + *In a seperate bowl*, whisk eggs, granulated sugar, brown sugar, and butter until combined.
    + Pour into the dry ingredients and mix until combined.
    + *Chill* for at least 2 hours.
    + Roll into 2 Tbsp dough balls and then roll them in confectioners' sugar
    + Bake at 350°F for 14 minutes until puffed and cracked, _edges will be set and cracks look slightly underdone._
  ]
)

#let chocochip_bites = recipe(
  "Chocolate Chip Cookie Bites",
  "325°F",
  "12-14 minutes",
  (
    ing(10, "tbsp", "butter", note:"melted and cooled"),
    ing(1/2, "tsp", "salt"),
    ing(1/2, "tsp", "baking soda"),
    ing(2/3, "cup", "brown sugar"),
    ing(1/2, "cup", "granulated sugar"),
    ing(1, none, "large eggs"),
    ing(1+1/2, "tsp", "vanilla extract"),
    ing(1+2/3, "cup", "all-purpose flour"),
    ing(1+2/3, "cup", "chocolate chips"),
  ),
  [
    + Spray 48 count worth of mini muffin pans.
    + *In a large bowl,* whisk the melted butter, salt, and baking soda.
    + Add in brown sugar and granulated sugar and mix well.
    + Whisk in egg and vanilla until combined.
    + Fold in flour until a few streaks of flour remain.
    + Add in the chocolate chips and mix until combined, _be careful not to overmix the dough_.
    + Divide the dough evenly between the muffin tins.
    + Bake at 325°F for 12-14 minutes, _they should be lightly browned on top and slightly firm around the edges._
  ]
)

#let chocochip_cookie_cake = recipe(
  "Chocolate Chip Cookie Cake",
  "350°F",
  "25-30 minutes",
  (
    ing(3/4, "cup", "butter", note:"melted"),
    ing(3/4, "cup", "brown sugar"),
    ing(1/2, "cup", "granulated sugar"),
    ing(1, none, "large eggs"),
    ing(1, none, "large eggs", note: "yolk"),
    ing(1+1/2, "tsp", "vanilla extract"),
    ing(2, "cup", "all-purpose flour"),
    ing(1, "tsp", "salt"),
    ing(1/2, "tsp", "baking soda"),
    ing(1/4, "tsp", "baking powder"),
    ing(1+2/3, "cup", "bittersweet chocolate", note: "coarsely chopped"),
    ing(none, none, "bittersweet chocolate", note: "finely chopped for garnish"),

  ),
  [
    + Spray 10in round cake pan with baking spray and flour.
    + *In a medium bowl,* whisk the melted butter, sugars, egg, egg yolk, and vanilla.
    + *In a new mediumbowl,* whisk flour, salt, baking soda, and baking powder.
    + Fold the dry bowl into the wet bowl until almost completely combined. 
    + Fold in Coarsely Chopped Chocolate until combined.
    + Press dough into an even layer in the cake pan.
    + Bake at 350°F for 25-30 minutes, _the surface should be dry and the edges lightly browned._
    + Let cool in pan on a wire rack.
    + Remove from pan to have Vanilla Buttercream small-star-tip piped around the edge and garnished with finely chopped chocolate.
  ]
)

#let chocochip_cookie_cake_icing = recipe(
  "Buttercream Icing",
  "Room Temp",
  "0 minutes",
  piping: true,
  (
    ing(1, "cup", "butter", note: "softened"),
    ing(1/2, "tsp", "salt"),
    ing(2+1/2, "cup", "confectioners' sugar"),
    ing(1, "tbsp", "heavy whipping cream"),
    ing(2, "tsp", "vanilla extract"),
  ),
  [
    + *In a stand mixer,* Beat at medium speed butter and salt.
    + *At slow speed,* gradually add confectioners sugar.
    + Beat in cream and vanilla.
    + *Slowly increase to high,* beat 1-2 minutes, _until pale and fluffy_.
  ]
)

#let chocolatecookiecake = {
  chocochip_cookie_cake
  chocochip_cookie_cake_icing
}

#let gingerbread = recipe(
  "Gingerbread Cookies",
  "375°F",
  "5-6 minutes",
  chill-time: "3 hours",
  (
    ing(1, "cup", "vegetable shortening"),
    ing(1, "cup", "granulated sugar"),
    ing(1, "cup", "molasses"),
    ing(2, "tbsp", "cider vinegar"),
    ing(1, none, "large eggs"),
    ing(1 + 1/2, "tsp", "baking soda"),
    ing(1, "tsp", "ground ginger"),
    ing(1, "tsp", "cinnamon"),
    ing(1, "tsp", "ground cloves"),
    ing(1/2, "tsp", "kosher salt"),
    ing(4, "cup", "all-purpose flour"),
  ),
  [
    + Cream the shortening and the granulated sugar until fluffy.
    + Add molasses, vinegar, and egg in a large bowl.
    + *In a seperate bowl,* combine ginger, baking soda, cinnamon, cloves, salt, and 4 cups of flour.
    + Combine to form a dough and *refrigerate for 3 hours.*
    + Bake at 350°F for 25-30 minutes.
    + Melt white chocolate (microwave??) and drizzle over bars. Allow chocolate to firm.
    + Flour surface and roll to 1/8 inch thickness.
    + Cut into shapes.
    + Bake at 375 for 5-6 minutes.
    + Ice Cookies with Royal Icing
  ]
)

#let royal = recipe(
  "Royal Icing",
  "Room Temp",
  "10 minutes",
  (
    ing(3, none, "large eggs", note: "whites only, room temp"),
    ing(2 + 1/2, "cup", "powdered sugar"),
    ing(1/4, "tsp", "cream of tartar"),
  ),
  [
    + Beat egg whites and 1/3 cup of sugar in a large bowl with a wisk.
    + Add cream of tartar and another 1/3 cup of sugar in the bowl with a wisk.
    + Beat for 10 minutes
    + Add the rest of sugar in the bowl with a wisk.
    + Color as desired
  ]
)

#let gingersnap = recipe(
  "Gingersnap Cookies",
  "350°F",
  "13 minutes",
  (
    ing(3/4, "cup", "butter", note:"softened"),
    ing(1, "cup", "granulated sugar"),
    ing(1, none, "large eggs"),
    ing(1/4, "cup", "molasses"),
    ing(1+1/2, "tsp", "vanilla extract"),
    ing(2, "cup", "all-purpose flour"),
    ing(2, "tsp", "baking soda"),
    ing(1/2, "tsp", "sea salt"),
    ing(1, "tsp", "ground ginger"),
    ing(2, "tsp", "cinnamon"),
  ),
  [
    + Cream the butter and the granulated sugar until fluffy.
    + Add molasses, vanilla, and egg in a large bowl until smooth.
    + *In a seperate bowl,* combine ginger, baking soda, cinnamon, salt, and flour.
    + Bake at 350°F for 13 minutes.
  ]
)

#let keylime_cookie = recipe(
  "Key Lime Pie Cheesecake Cookies",
  "350°F",
  "12 or 16 minutes",
  chill-time: "15 minutes",
  (
    ing(2 + 1/2, "cup", "all-purpose flour"),
    ing(1, "cup", "graham cracker crumbs"),
    ing(2, "tsp", "cornstarch"),
    ing(2, "tsp", "baking powder"),
    ing(1, "tsp", "baking soda"),
    ing(1/2, "tsp", "sea salt"),
    ing(2, "stick", "butter", note: "softened"),
    ing(1, "cup", "cane sugar"),
    ing(1/2, "cup", "dark brown sugar"),
    ing(1/2, "cup", "milk"),
    ing(2, "tsp", "vanilla extract"),
  ),
  [
    + Allow butter and cream cheese to reach room temperature. Preheat oven to 350°F.
    + Process graham crackers into fine crumbs using a food processor.
    + *In a separate bowl,* combine graham cracker crumbs, flour, baking powder, baking soda, cornstarch, and salt.
    + Cream softened butter *(DO NOT INCLUDE CREAM CHEESE, IT IS FOR THE ICING)* with both sugars until fluffy. Add milk and vanilla.
    + Fold dry ingredients into wet mixture in two batches. Avoid overmixing.
    + Divide dough into 16 large cookie portions and arrange on baking sheets. _(In 2026, we did 36 portions and then baked for 12 minutes)_
    + *Chill for 15 minutes.* 
    + Bake at 350°F for 12 or 16 minutes.
    + Allow cookies to cool completely.
    + Add icing and garnish with graham cracker crumbs and lime zest.
  ]
)

#let keylime_icing = recipe(
  "Key Lime Buttercream Icing",
  "Room Temp",
  "0 minutes",
  piping: true,
  (
    ing(2, "oz", "cream cheese", note: "softened"),
    ing(1/2, "stick", "butter", note: "softened"),
    ing(1, "tbsp", "lime juice"),
    ing(2, "tsp", "lime zest"),
    ing(1, "cup", "powdered sugar"),
  ),
  [
    + Blend all ingredients on high speed until smooth.
    + Pipe spiral patterns using a pastry bag.
  ]
)

#let keylime = {
  keylime_cookie
  keylime_icing
}


#let lemon_cookie = recipe(
  "Lemon Meltaway Cookies",
  "350°F",
  "10 minutes",
  chill-time: "30 minutes",
  (
    ing(1, "cup", "powdered sugar"),
    ing(2, "stick", "butter", note: "softened"),
    ing(2, "tbsp", "lemon zest"),
    ing(2, none, "large eggs", note: "yolks only"),
    ing(1 + 3/4, "cup", "all-purpose flour"),
    ing(1, "tbsp", "cornstarch"),
    ing(1/4, "tsp", "salt"),
  ),
  [
    + Beat sugar, butter, and lemon zest in a large bowl.
    + Scrape down bowl and combine egg yolks.
    + *In a seperate bowl*, combine flour, starch, and salt.
    + Add to lemon mixture.
    + Chill for 30 minutes.
    + Bake at 350°F for 8-10 minutes.
    + Let cookies cool.
    + Spoon Glaze over cookies.
  ]
)

#let lemon_glaze = recipe(
  "Glaze",
  "Room Temp",
  "0 minutes",
  (
    ing(1, "cup", "powdered sugar"),
    ing(1, "tbsp", "lemon juice"),
  ),
  [
    + In bowl, wisk powder sugar and 1/2 tbsp of lemon juice.
    + Add additional lemon juice if not glaze-y enough.
  ]
)

#let lemon = {
  lemon_cookie
  lemon_glaze
}

#let nutella = recipe(
  "Nutella Cookies",
  "350°F",
  "10 minutes",
  freeze-time: "30 minutes + 15 minutes",
  (
    ing(1 + 1/2, "cup", "Nutella", note:"pre-frozen for 30ish minutes"),
    ing(1, "cup", "brown sugar"),
    ing(1/2, "cup", "granulated sugar"),
    ing(2, "stick", "butter", note: "softened"),
    ing(2, none, "large eggs"),
    ing(2, "tbsp", "milk"),
    ing(2, "tsp", "vanilla extract"),
    ing(2, "cup", "all-purpose flour"),
    ing(1, "cup", "dark cocoa powder"),
    ing(1, "tsp", "baking soda"),
    ing(1, "tsp", "salt"),
    ing(none, none, "flaky salt"),
  ),
  [
    + On a parchment paper baking sheet, scoop 24 1-tablespoon balls of nutella. *Freeze for 30 minutes*
    + Beat sugars and butter in a large bowl.
    + Add eggs, milk, vanilla.
    + Then add flour, cocoa, baking soda and salt.
    + *Freeze dough for 15 minutes*.
    + Create cookie dough pancakes.
    + Trap the nutella balls between 2 pancakes and pinch down the edges.
    + Place onto baking sheet spacing cookies 2 inches apart.
    + Sprinkle cookies with flaky salt and bake at 350F until puffed (15 minutes).
  ]
)

#let obmadeleines = recipe(
  "Orange & Brown Butter Madeleines",
  "425°F",
  "12-15 minutes",
  chill-time: "60 minutes",
  (
    ing(1/2, "cup", "butter", note: "softened"),
    ing(3, none, "large eggs"),
    ing(1/2, "cup", "granulated sugar"),
    ing(2, "tsp", "orange zest"),
    ing(1, "tsp", "vanilla extract"),
    ing(3/4, "cup", "superfine brown rice flour"),
    ing(1/2, "cup", "almond flour"),
    ing(3, "tbsp", "tapioca starch"),
    ing(1/2, "tsp", "baking powder"),
    ing(1/2, "tsp", "salt"),
    ing(0, "cup", "powdered sugar", note:"for dusting"),
  ),
  [
    + In a small saucepan on medium-heat, melt butter until milk solids start to carmelize. Pour this brown butter into a bowl to the side to cool.
    + Beat egss, granulated sugar, orange zest, and vanilla for around *5 minutes*, _until thick and pale._
    + Gently fold in brown rice flour, almond flour, tapioca starch, baking powder, and salt. *Try to keep as much air as possible in the batter.*
    + *With no streaks of flour left,* pour in the brown butter and gently fold in keeping as much air as possible.
    + *Chill dough in bowl for 1 hour*

    + Preheat the oven to 425F
    + Grease *Madeleine Pan*
    + Fit a pastry bag with medium (1/2 in) tip.
    + Fill pan holes mostly to the top.
    + Bake for 12-15 until they are golden brown and set in the center.
    + Carefully unmold the madeleines and dust with powdered sugar.
  ]
)

#let peppermint = recipe(
  "Peppermint Melting Moments Cookies",
  "350°F",
  "10 minutes",
  chill-time: "2 hours",
  (
    ing(1/3, "cup", "powdered sugar", note: "sifted"),
    ing(2, "stick", "butter", note: "softened"),
    ing(1/4, "tsp", "peppermint extract"),
    ing(3/4, "cup", "cornstarch"),
    ing(1, "cup", "all-purpose flour"),
    ing(none, none, "crushed peppermint"),
  ),
  [
    + Beat sugar and butter in a large bowl.
    + Add in the extract.
    + Add in cornstarch and flour.
    + Wrap bowl in plastic and *Chill for 2 hours*.
    + Use a 1 inch scoop to place dough 2 inches apart.
    + Bake at 350°F for 12 minutes.
    + Cool for at least 10 minutes.
    + Add frosting when cool with a dusting of crushed peppermint.
  ]
)

#let pmint_frosting = recipe(
  "Peppermint Moments Frosting",
  "Room Temp",
  "0 minutes",
  (
    ing(1 + 1/3, "cup", "powdered sugar", note: "sifted"),
    ing(1/4, "tsp", "peppermint extract"),
    ing(none, none, "cream", note: "or milk, to thin"),
  ),
  [
    + In bowl, wisk sugar and extract.
    + Add milk or cream to make spreadable.
  ]
)

#let ptin = recipe(
  "Peppermint Muffin-Tin Cookies",
  "350°F",
  "13-15 minutes",
  chill-time: "60 minutes",
  (
    ing(3/4, "cup", "granulated sugar"),
    ing(1 + 1/2, "stick", "butter", note: "softened"),
    ing(1, "tsp", "vanilla extract"),
    ing(1/4, "tsp", "peppermint extract"),
    ing(1, none, "large eggs"),
    ing(2 + 1/2, "cup", "all-purpose flour"),
    ing(1/4, "tsp", "baking powder"),
    ing(1/4, "tsp", "salt"),
    ing(none, none, "red food coloring"),
    ing(none, none, "peppermint patties"),
    ing(none, none, "red and white sprinkles"),
  ),
  [
    + Beat sugar and softened butter in a large bowl until smooth.
    + Beat in egg, vanilla, and peppermint.
    + *In a seperate bowl,* mix remaining ingredients then and fold into the mixture.
    + Remove half the dough and add in red food coloring
    + Alternating with red and white doughs, line the bottom of the muffin tin.
    + Press the dough and press in 1 patty.
    + Cover with an equal amount of dough.
    + Sprinkle sprinkles on top
    + *Chill dough in fridge for 60 minutes.*
    + Bake at 350°F for 13-15 minutes.
  ]
)

#let pwheel = recipe(
  "Peppermint Pinwheels Cookies",
  "350°F",
  "13-15 minutes",
  chill-time: "2.5 hours",
  (
    ing(3/4, "cup", "granulated sugar"),
    ing(1 + 1/2, "stick", "butter", note: "softened"),
    ing(1, "tsp", "vanilla extract"),
    ing(1/2, "tsp", "peppermint extract"),
    ing(1, none, "large eggs"),
    ing(2, "cup", "all-purpose flour"),
    ing(1/2, "tsp", "baking powder"),
    ing(1/4, "tsp", "salt"),
    ing(none, none, "red food coloring"),
    ing(none, none, "green food coloring"),
    ing(none, none, "coarse sugar"),
  ),
  [
    + Beat sugar and softened butter in a large bowl until smooth.
    + Beat in egg, vanilla, and peppermint.
    + *In a seperate bowl,* mix remaining dry ingredients then and fold into the mixture.
    + Split the dough into thirds.
      + Add in red one to one third.
      + Add in green to another third.
      + One third will be plain dough.
    + Place each piece of dough on a separate sheet of plastic wrap and pat into a 4-inch square.
    + Wrap and *refrigerate until firm, at least 1 hour.*
    + Flour dough and roll out between 2 sheets of parchment paper.
    + Repeat with the other 2 colors.
    + *Chill for another 30 minutes*
    + Carefully layer each dough sheet on top of each other.
    + Cut in half crosswise.
    + Roll each length into a tight log. (Note: parchment can be your friend.)
    + Transfer to *Chill for 1 hour*.
    + Slice into roughly 1/4-inch rounds
    + Sprinkle with coarse sugar
    + Bake at 350°F for 13-15 minutes.
  ]
)

#let santa_trash = recipe(
  "Santa's Trash Cookies",
  "350°F",
  "13-15 minutes",
  (
    ing(1/2, "cup", "granulated sugar"),
    ing(1/2, "cup", "brown sugar"),
    ing(1, "stick", "butter", note: "softened"),
    ing(1, none, "large eggs"),
    ing(2, "tsp", "vanilla extract"),
    ing(2 + 1/4, "cup", "all-purpose flour"),
    ing(1, "tsp", "baking powder"),
    ing(1/4, "tsp", "salt"),
    ing(none, none, "potato chips"),
    ing(none, none, "pretzels"),
    ing(none, none, "chocolate chips"),
    ing(none, none, "sprinkles"),
    ing(none, none, "flaky salt"),
  ),
  [
    + Beat sugar and softened butter in a large bowl until smooth.
    + Beat in egg and vanilla.
    + *In a seperate bowl,* mix flour, baking powder, and salt then and fold into the mixture.
    + Gently fold in most of the potato chips, pretzels, chocolate chips, and sprinkles.
    + Scoop out 2 tbsp size dough balls
    + Flatten and add remaining chips, pretzels, and sprinkles on top.
    + Lightly sprinkle flaky salt.
    + Bake at 350°F for 13-15 minutes.
  ]
)

#let ssb_cookie = { 
  recipe(
  "Snickerdoodle Shortbread",
  "350°F",
  "18-22 minutes",
  chill-time: "2 hours",
  (
    ing(2, "cup", "all-purpose flour"),
    ing(1, "tsp", "salt"),
    ing(1, "tsp", "cinnamon"),
    ing(1, "cup", "butter"),
    ing(1/2, "cup", "granulated sugar"),
    ing(1, "tsp", "vanilla extract"),
  ),
  [
    + *In a mixer bowl,* Cream butter and sugar, _until fluffy and airy_.
    + Add in the vanilla extract.
    + *In a large bowl,* mix flour, salt, and cinnamon.
    + Slowly add dry ingredients, _do not overmix_.
    + Turn out completed dough onto a floured surface, and created 2 logs.
    + Roll in parchment paper and *Chill for 2 hours*.
    + Unroll onto a cutting board and slice quarter to half inch slices. _You should get about 16-20 cookies_.
    + Bake for 18-22. *Rotate the pan halfway through*. _They should come out with a golden ring around the edge with a little give in the center._
    + See original for more clarity
  ]
)
set align(right)
pad(x: 1.25in, tiaoma.qrcode("https://bakingthegoods.com/snickerdoodle-shortbread-cookies/print/28066/", width: 2cm))

}

#let ssb_icing = recipe(
  "Icing",
  "Room Temp",
  "0 minutes",
  (
    ing(1, "cup", "powdered sugar", note: "shifted"),
    ing(2, "tbsp", "lemon juice"),
  ),
  [
    + Whisk cinnamon and sugar
    + Sift powdered sugar into a medium bowl.
    + Whisk in lemon juice slowly, _it should run smooth like a ribbon off of the whisk_.
      - If it feels too thin, add more sifted powdered sugar.
      - If it feels to thick, add a bit more lemon juice.
    + Wave the whisk in a zig-zag to drizzle the icing.
    + Sprinkle the cinnamon sugar mix while the icing is still wet.
    + Let sit for at least an hour.
  ]
)

#let ssb_sprinkle = recipe(
  "Sprinkle",
  "350°F",
  "15 minutes",
  (
    ing(1/8, "cup", "granulated sugar"),
    ing(3, "tsp", "cinnamon"),
  ),
  [
    +
  ]
)

#let snickerdoodlesb = {
  ssb_cookie
  ssb_icing
  ssb_sprinkle
}



#let snowball = recipe(
  "Snowball Cookies",
  "350°F",
  "15 minutes",
  (
    ing(1, "cup", "all-purpose flour"),
    ing(1+1/2, "cup", "walnuts", note: "finely chopped"),
    ing(1/4, "cup", "granulated sugar"),
    ing(0, "tsp", "salt"),
    ing(1, "tsp", "vanilla extract"),
    ing(1/2, "cup", "butter", note: "chopped and softened"),
    ing(1, "cup", "powdered sugar"),
  ),
  [
    + *In a large bowl,* mix flour, walnuts, granulated sugar, vanilla and salt.
    + Add in butter and combine by hand until the mixture resembles a coarse meal.
    + Scoop out 2 tbsp size dough balls
    + Bake at 350°F for 15 minutes.
    + *While still warm,* roll cookies in powdered sugar.
    + *When completely cool on rack,* dust again.
  ]
)

#let tswift = recipe(
  "TSwift Chai Cookies",
  "350°F",
  "10 minutes",
  chill-time: "1 hour",
  (
    ing(1, "stick", "butter", note: "softened"),
    ing(1/2, "cup", "vegetable oil"),
    ing(1/2, "cup", "granulated sugar"),
    ing(1/2, "cup", "powdered sugar"),
    ing(1, none, "large eggs"),
    ing(2, "tsp", "peppermint extract"),
    ing(2, "cup", "all-purpose flour"),
    ing(1/2, "tsp", "baking soda"),
    ing(1/4, "tsp", "salt"),
    ing(1, none, "chai tea bag"),
  ),
  [
    + Beat butter in a large bowl.
    + Mix in vegetable oil, then sugars.
    + Add egg and vanilla
    + *In a seperate bowl,* Mix flour, baking soda, salt, and chai.
    + Add into main mixture.
    + Wrap bowl in plastic and *Chill for 1 hour*.
    + Scoop tablespoons of dough 2 inches apart.
    + Slightly press into dough a sprinkle the tops with sugar.
    + Bake at 350°F for 9-10 minutes.
    + Cool for at least 10 minutes.
    + Add icing when cooled.
  ]
)

#let tswift_icing = recipe(
  "TSwift Chai Frosting",
  "Room Temp",
  "0 minutes",
  (
    ing(1 + 1/2, "cup", "powdered sugar"),
    ing(1/4, "tsp", "nutmeg"),
    ing(1/4, "tsp", "cinnamon"),
    ing(3, "tbsp", "eggnog"),
  ),
  [
    + In bowl, wisk sugar and spices.
    + Add 2 tabsp of eggnog.
    + Add more eggnog to make spreadable.
  ]
)



// --- Display ---------------------------------------------------------

#shopping
#pagebreak()

#keylime
#pagebreak()
#blossom
#pagebreak()
#nutella
#pagebreak()
#lemon
#pagebreak()
#snowball
#pagebreak()
#chococrinkle
#pagebreak()
#gingersnap
#pagebreak()
#obmadeleines
#pagebreak()
#chaisnickerdoodle
#pagebreak()
#snickerdoodlesb
#pagebreak()
#chocochip_bites
#pagebreak()
#chocolatecookiecake

#pagebreak()

  #align(
    center + top,
    columns(
      gutter: 4%,
      [
        = 2026 Notes/Changelog
      ]
    )
  )

  #v(8pt)
  #line(length: 100%)

+ OB Madeleines
  - Typo on zest for OB Madeleines
  - Clarifying the timing on beating the wets.
  - *Dough ready @ 1045*
  - Still a second batch with a few left over.
+ Key Lime Cookies
  - We did 36 instead of 16. *Still need to log timing.* 12 mins
  - We also accidentally added cream cheese to the cookie dough.
  - We just have icing
+ Nutella
  - Freeze Nutella for 30ish minutes prior to initial scooping for easier manipulation.
  - We will have a second batch after more freezing.
  - Explore Baby Nutella Cookie Bites
+ Lemon Meltaway
  - Made the chilling on lemon meltaway explicit
  - 1105
  - Icing and baking
+ Choco-crinkle cookies
  - in fridge
+ PB Blossoms
  - make sure we call out how small balls should be.
+ Snickerdoodle Shortbread
  - I have updated the chill annotation.
+ Gingersnap
  - 
+ Cookie Cake
  - We are using chocolate chips instead of chopped chocolate.
+ Chai  Snickerdoodle
+ Snowball
+ Chocolate Chip Bites

