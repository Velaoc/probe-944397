# A few starter messages so the wall looks alive on first load.
#
# Seeds are optional: this application boots, migrates, and serves every page
# with a completely empty database, and nothing here is required in
# production. The guestbook simply looks friendlier with a handful of notes.

Message.create!(
  name: "Ada",
  body: "What a lovely place to stop by. Wishing everyone who visits a wonderful day!"
)

Message.create!(
  name: "Grace",
  body: "Dropping a note from the road — this guestbook is a delight."
)

Message.create!(
  name: "Alan",
  body: "First to sign the new guestbook. The wall looks great!"
)
