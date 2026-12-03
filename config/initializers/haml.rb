# Haml 6+ quotes attributes with double quotes. Haml 5 used single quotes,
# which the ratings request spec asserts.
Haml::RailsTemplate.set_options attr_quote: "'"
