# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     ElixirPhoenixScifi.Repo.insert!(%ElixirPhoenixScifi.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.


alias ElixirPhoenixScifi.Repo
alias ElixirPhoenixScifi.Writers.Writer
alias ElixirPhoenixScifi.Countries.Country
alias ElixirPhoenixScifi.Books.Book

country =
  %Country{name: "England"}
  |> Repo.insert!()

writer = %Writer{
  name: "Herbert George Wells",
  country: country
}
|> Repo.insert!()

book = %Book{
  title: "The Time Machine",
  year: 1895,
  writers: [writer]
}
|> Repo.insert!()


writer = %Writer{
  name: "John Wyndham",
  country: country
}
|> Repo.insert!()

book = %Book{
  title: "The Day of the Triffids",
  year: 1951,
  writers: [writer]
}
|> Repo.insert!()



country =
  %Country{name: "Poland"}
  |> Repo.insert!()

writer = %Writer{
  name: "Janusz Andrzej Zajdel",
  country: country
}
|> Repo.insert!()

book = %Book{
  title: "The Lower Limit",
  year: 1982,
  writers: [writer]
}
|> Repo.insert!()

country =
  %Country{name: "Second Polish Republic"}
  |> Repo.insert!()

writer = %Writer{
  name: "Stanislaw Herman Lem",
  country: country
}
|> Repo.insert!()

book = %Book{
  title: "Solaris",
  year: 1961,
  writers: [writer]
}
|> Repo.insert!()



country =
  %Country{name: "Soviet Union"}
  |> Repo.insert!()

writer1 = %Writer{
  name: "Arkady Strugatsky",
  country: country
}
|> Repo.insert!()

writer2 = %Writer{
  name: "Boris Strugatsky",
  country: country
}
|> Repo.insert!()

book = %Book{
  title: "Dead Mountaineer's Hotel",
  year: 1970,
  writers: [writer1, writer2]
}
|> Repo.insert!()

writer = %Writer{
  name: "Olga Larionova",
  country: country
}
|> Repo.insert!()

book = %Book{
  title: "Leopard from the top of Kilimanjaro",
  year: 1965,
  writers: [writer]
}
|> Repo.insert!()


country =
  %Country{name: "U.S."}
  |> Repo.insert!()


writer = %Writer{
  name: "Robert Anson Heinlein",
  country: country
}
|> Repo.insert!()

book = %Book{
  title: "Glory Road",
  year: 1963,
  writers: [writer]
}
|> Repo.insert!()

writer = %Writer{
  name: "Robert Franklin Young",
  country: country
}
|> Repo.insert!()

book = %Book{
  title: "When Time Was New",
  year: 1964,
  writers: [writer]
}
|> Repo.insert!()
