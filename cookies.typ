// --- Recipe Header Block --------------------------------------------
#let recipe-header(
  title,
  oven-temp,
  bake-time,
  chill-time: none,       // optional
  freeze-time: none,       // optional
  piping: none,       // optional
) = {
  // top-right info block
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

  // Layout: title left, info box right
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

  // Divider line under header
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
  recipe-header(
    title,
    oven-temp,
    bake-time,
    chill-time: chill-time,
    freeze-time: freeze-time,
    piping: piping
  )

  // Ingredients + Steps in two columns
  columns(
    gutter: 20pt,
    [
      == Ingredients
      #ingredients

      #colbreak()

      == Instructions
      #steps
    ]
  )
}

// --------------------------------------------------------------------

#let sugar = recipe(
  "Rolled Sugar Cookies",
  "400°F",
  "8 minutes",
  chill-time: "60 minutes",
  [
    - 2 cups white sugar
    - 3 sticks butter, softened
    - 4 eggs
    - 1 tsp vanilla
    - 5 cups flour
    - 2 tsp baking powder
    - 1 tsp salt
  ],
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
  [
    - 1 cup granulated sugar
    - 2 sticks butter, softened and unsalted
    - 1 egg
    - 2 tsp vanilla
    - 2 cups flour
    - 1/2 tsp salt
    - 2 tbsp Milk
  ],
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
  [
    - 1/2 cup granulated sugar
    - 1/2 cup brown sugar
    - 1/2 cup peanut butter
    - 1 stick butter, softened and unsalted
    - 1 egg
    - 1 1/2 cups flour
    - 3/4 tsp baking soda
    - 1/2 tsp baking powder
    - 36 Kisses
  ],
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
  [
    - 2 large eggs
    - 3 tbsp molasses
    - 1 tsp vanilla
    - 1 3/4 cup brown sugar
    - 1 1/3 sticks butter, melted
    - 2 cups flour
    - 1/2 tsp baking powder
    - 2 tsp ground ginger
    - 1 tsp cinnamon
    - 1/4 tsp ground cloves
    - 3/4 tsp kosher salt
    - 2oz white chocolate
  ],
  [
    + Grease a 9X13 baking dish
    + Beat eggs in a large bowl.
    + Add molasses, vanilla, brown sugar, and melted butter. Mix until combined.
    + Add in flour, baking powder, ground ginger, cinnamon, cloves, and salt. Mix until there are no streaks of flour.
    + Bake at 350°F for 25-30 minutes.
    + Melt white chocolate (microwave??) and drizzle over bars. Allow chocolate to firm.
  ]
)

#let gingerbread = recipe(
  "Gingerbread Cookies",
  "375°F",
  "5-6 minutes",
  chill-time: "3 hours",
  [
    - 1 cup vegetable shortening
    - 1 cup granulated sugar
    - 1 cup molasses
    - 2 tbsp cider vinegar 
    - 1 large egg
    - 1 1/2 tsp baking soda
    - 1 tsp ground ginger
    - 1 tsp cinnamon
    - 1 tsp ground cloves
    - 1/2 tsp kosher salt
    - 4 cups flours
  ],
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
  [
    - 3 large egg whites, room temp
    - 2 1/2 cups of confectioners' sugar
    - 1/4 tsp cream of tartar
  ],
  [
    + Beat egg whites and 1/3 cup of sugar in a large bowl with a wisk.
    + Add cream of tartar and another 1/3 cup of sugar in the bowl with a wisk.
    + Beat for 10 minutes
    + Add the rest of sugar in the bowl with a wisk.
    + Color as desired
  ]
)

#let lemon = recipe(
  "Lemon Meltaway Cookies",
  "350°F",
  "10 minutes",
  [
    - 1 cup powdered sugar
    - 2 sticks butter, softened and unsalted
    - 2 Tbsp lemon zest
    - 2 large egg yolks
    - 1 3/4 cups flour
    - 1 tbsp corn starch
    - 1/4 tsp salt
  ],
  [
    + Beat sugar, butter, and lemon zest in a large bowl.
    + Scrape down bowl and combine egg yolks.
    + *In a seperate bowl*, combine flour, starch, and salt.
    + Add to lemon mixture.
    + If dough is sticky you can chill for 30 minutes.
    + Bake at 350°F for 8-10 minutes.
    + Let cookies cool.
    + Spoon Glaze over cookies.
  ]
)

#let lemon_glaze = recipe(
  "Glaze",
  "Room Temp",
  "0 minutes",
  [
    - 1 cup of powdered sugar
    - 1/2 - 1 tbsp lemon juice
  ],
  [
    + In bowl, wisk powder sugar and 1/2 tbsp of lemon juice.
    + Add additional lemon juice if not glaze-y enough.
  ]
)

#let nutella = recipe(
  "Nutella Cookies",
  "350°F",
  "10 minutes",
  freeze-time: "30 minutes",
  [
    - 1 1/2 cup Nutella
    - 1 cup brown sugar
    - 1/2 cup sugar
    - 2 sticks butter, softened and unsalted
    - 2 large eggs
    - 2 tbsp milk
    - 2 tsp vanilla
    - 2 cups flour
    - 1 cups dark cocoa powder
    - 1 tsp baking soda
    - 1 tsp salt
    - flaky salt
  ],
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

#let peppermint = recipe(
  "Peppermint Melting Moments Cookies",
  "350°F",
  "10 minutes",
  chill-time: "2 hours",
  [
    - 1/3 cup sifted confectioners's sugar
    - 2 sticks butter, softened and unsalted
    - 1/4 tsp peppermint extract
    - 3/4 cup cornstarch
    - 1 cups flour
    - crushed peppermint
  ],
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
  [
    - 1 1/3 cup of confectioner's sifted sugar
    - 1/4 tsp peppermint extract
    - milk or cream to thin
  ],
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
  [
    - 3/4 cups sugar
    - 1 1/2 sticks butter, softened
    - 1 tsp vanilla
    - 1/4 tsp peppermint
    - 1 large egg
    - 2 1/2 cups flour
    - 1/4 tsp baking powder
    - 1/4 tsp salt
    - red food coloring
    - peppermint patties
    - red and white sprinkles
  ],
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
  [
    - 3/4 cups sugar
    - 1 1/2 sticks butter, softened
    - 1 tsp vanilla
    - 1/2 tsp peppermint
    - 1 large egg
    - 2 cups flour
    - 1/2 tsp baking powder
    - 1/4 tsp salt
    - red food coloring
    - green food coloring
    - coarse sugar
  ],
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
  [
    - 1/2 cup granulated sugar
    - 1/2 cup brown sugar
    - 1 stick butter, softened
    - 1 large egg
    - 2 tsp vanilla
    - 2 1/4 cups flour
    - 1 tsp baking powder
    - 1/4 tsp salt
  ],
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

#let tswift = recipe(
  "TSwift Chai Cookies",
  "350°F",
  "10 minutes",
  chill-time: "1 hour",
  [
    - 1 sticks butter, softened and unsalted
    - 1/2 cup vegetable oil
    - 1/2 cup granulated sugar
    - 1/2 cup powdered sugar
    - 1 large egg
    - 2 tsp peppermint extract
    - 2 cups flour
    - 1/2 tsp baking soda
    - 1/4 tsp salt
    - 1 teabag chai tea
  ],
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
  [
    - 1 1/2 cup of powdered sugar
    - 1/4 tsp nutmeg
    - 1/4 tsp cinnamon
    - 2 - 3 tbsp eggnoog
  ],
  [
    + In bowl, wisk sugar and spices.
    + Add 2 tabsp of eggnog.
    + Add more eggnog to make spreadable.
  ]
)

#sugar
#pagebreak()
#butter
#pagebreak()
#blossom
#pagebreak()
#blondies
#pagebreak()
#gingerbread
#royal
#pagebreak()
#lemon
#lemon_glaze
#pagebreak()
#nutella
#pagebreak()
#peppermint
#pmint_frosting
#pagebreak()
#ptin
#pagebreak()
#pwheel
#pagebreak()
#santa_trash
#pagebreak()
#tswift
#tswift_icing





