// Colorado Land Listings: Power Query (M)

// ---- Raw CSV ----
let
    Csv = Csv.Document(File.Contents("C:\\path\\colorado_land_listings.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.None]),
    Promoted = Table.PromoteHeaders(Csv, [PromoteAllScalars = true])
in
    Promoted

// ---- Listings ----
let
    Source = #"Raw CSV",
    BlankToNull = Table.ReplaceValue(Source, "", null, Replacer.ReplaceValue, {"date_sold", "sold_price", "days_on_market", "sold_price_per_acre", "pct_of_list"}),
    // The per-acre and percent columns are worked out again below, from unrounded prices
    Removed = Table.RemoveColumns(BlankToNull, {"state", "price_per_acre", "sold_price_per_acre", "pct_of_list"}),
    Typed = Table.TransformColumnTypes(Removed, {{"record_id", Int64.Type}, {"acres", type number}, {"list_price", type number}, {"date_listed", type date}, {"date_sold", type date}, {"sold_price", type number}, {"days_on_market", Int64.Type}}, "en-US"),
    YesNo = Table.TransformColumns(Typed, {{"water_rights", each if Text.Lower(_) = "true" then "Yes" else "No", type text}, {"streams", each if Text.Lower(_) = "true" then "Yes" else "No", type text}, {"hunting", each if Text.Lower(_) = "true" then "Yes" else "No", type text}, {"fishing", each if Text.Lower(_) = "true" then "Yes" else "No", type text}, {"residence", each if Text.Lower(_) = "true" then "Yes" else "No", type text}, {"conservation_easement", each if Text.Lower(_) = "true" then "Yes" else "No", type text}}),
    Renamed = Table.RenameColumns(YesNo, {{"record_id", "Listing ID"}, {"property_name", "Property"}, {"county", "County"}, {"acres", "Acres"}, {"list_price", "List Price"}, {"status", "Status"}, {"date_listed", "Date Listed"}, {"date_sold", "Date Sold"}, {"sold_price", "Sold Price"}, {"days_on_market", "Days to Sell"}, {"water_rights", "Water Rights"}, {"streams", "Streams"}, {"hunting", "Hunting"}, {"fishing", "Fishing"}, {"residence", "Residence"}, {"conservation_easement", "Conservation Easement"}}),
    PerAcre = Table.AddColumn(Renamed, "Price per Acre", each [List Price] / [Acres], type number),
    Pct = Table.AddColumn(PerAcre, "Pct of List", each if [Sold Price] = null then null else [Sold Price] / [List Price], type number),
    SizeNo = Table.AddColumn(Pct, "Size No", each if [Acres] < 100 then 1 else if [Acres] < 250 then 2 else if [Acres] < 500 then 3 else if [Acres] < 1000 then 4 else 5, Int64.Type),
    Size = Table.AddColumn(SizeNo, "Size", each {"Under 100 acres", "100 to 249", "250 to 499", "500 to 999", "1,000 or more"}{[Size No] - 1}, type text),
    WaitNo = Table.AddColumn(Size, "Wait No", each if [Days to Sell] = null then null else if [Days to Sell] <= 90 then 1 else if [Days to Sell] <= 180 then 2 else if [Days to Sell] <= 365 then 3 else 4, Int64.Type),
    Wait = Table.AddColumn(WaitNo, "Time to Sell", each if [Wait No] = null then null else {"Up to 90 days", "91 to 180", "181 to 365", "Over a year"}{[Wait No] - 1}, type text),
    YearListed = Table.AddColumn(Wait, "Year Listed", each Text.From(Date.Year([Date Listed])), type text)
in
    YearListed

// ---- Features ----
let
    // One row per listing and feature, so features can be compared side by side
    Source = Table.SelectColumns(Listings, {"Listing ID", "Water Rights", "Streams", "Hunting", "Fishing", "Residence", "Conservation Easement"}),
    Unpivoted = Table.UnpivotOtherColumns(Source, {"Listing ID"}, "Feature", "Has Feature"),
    Typed = Table.TransformColumnTypes(Unpivoted, {{"Feature", type text}, {"Has Feature", type text}})
in
    Typed
