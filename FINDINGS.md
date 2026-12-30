# Helsinki by city bike: all findings

23.9 million rides in Helsinki and Espoo: a city's diary, the day the metro stopped, and how much of tomorrow a model can see.

This is the long version of [the page](https://meliharik.github.io/helsinki-bike-analysis/). `report/findings.py` in [nordic-bikes](https://github.com/meliharik/nordic-bikes) writes it from the result files, so its numbers always match them.

## The bikes keep a diary

I asked the data one question: when was a quiet stand suddenly full? Then I looked up what had happened there. The bikes had noticed a gold medal, an eclipse and a street party that moves every summer.

> **How the days were found**
>
> Every stand, every hour, all ten years: rides in a window of three hours against the median of the same window in the five weeks before and after. The list of surprises came out of that comparison alone. The reasons are mine, checked against news and event pages, which are linked at the end.
>
> The strongest surprise that I cannot explain for certain is the sixth one. Helsinki spent the first pandemic summer at open air parties, and 97 bikes leaving an island bridge between two and three in the morning look very much like the end of one.

### The party that moves house

Every August the Kallio Block Party takes over a different corner of the district. The arrivals give the address away. For three of the seven years I found the closed streets in announcements of the city and the transport authority, and the bikes were right each time.

Arrivals on 1 May around Kaivopuisto and on the Flow Festival weekend, as a multiple of a normal day there. In 2018 it rained on the picnic, in 2020 and 2021 the pandemic called off both.

## The morning never came back

Helsinki rode most in 2019: 3.6 million rides from 349 stands. Then the offices went home. The city kept adding stands, 451 by now, and still the rides settled at 2.4 million a year, a third fewer.

What is missing is above all the morning. At stands open in both years, workday rides between six and nine fell by 52% from 2019 to 2023, evening rides by 37%. In Oslo it was the evening that lost most.

> **Why the difference between the two cities**
>
> Statistics Finland counts 16 percent of employees who mainly worked from home in 2023, four times as many as in 2018, and the travel survey of the Helsinki region names remote work as the reason why people make fewer trips. In Oslo the loss follows short evening hops instead, the kind that rental scooters took over. Both forces were at work in both cities. The hours show which one weighed more.

### A cold summer, a hot one, and the rest

I gave every year the weather that is usual for its weeks and counted again. The cold summer of 2017 cost 7% of the rides, the hot one of 2018 gave 5%, and the warm one of 2024 gave 5%. All other years move by less than one percent. The fall since 2019 stays as deep as it was: 33% as counted, 33% with the usual weather.

The commute lost weight. In 2019 43% of the workday rides started in rush hour, in 2021 37%, and by 2025 it was 41% again.

> **How this was measured**
>
> The model of daily rides behind the temperature curve gives every day an effect of its weather. Each day is moved to the average effect that the weather of the same weeks had in all years, and the days are added up again. The ranges come from drawing the model again and again.
>
> The model learns from single days. To see whether it holds for longer spells too, whole months were compared with the same months a year before and after. For every 10 rides that the model gives to the weather, the months show 9. Some people only wait for the next dry day. That makes the true effect on a whole year smaller, not larger.

## The day the metro stopped

On 16 and 17 September 2021 the drivers of metro and trams were on strike, and the transport authority advised people to cycle or share a car. They cycled. Thursday saw 30% more rides than season, weekday and weather would give, Friday 38% more. On Wednesday and Saturday everything was normal.

These were not the usual hops. Rides under a kilometre became fewer, rides of more than two kilometres grew by about half. For two days the bike did not feed the metro. It was the metro.

## The last kilometre belongs to the bike

Only 94 of 454 stands are within 250 metres of a metro or train station. More than half of all rides, 54%, touch one of them.

The day has a tide. At five in the morning 51% of the rides end at a station, at eleven at night 23%. In the evening the bikes leave the stations and carry people home.

The ten busiest pairs of stands in the city have one thing in common: exactly one end is at a station.

On an average workday 833 bikes stand somewhere else at 13:00 than at five in the morning. They gather at the offices of Ruoholahti and Salmisaari and in the centre, and they leave the new homes at the western harbour and on Sompasaari.

**The busiest pairs, April 2024 to October 2025**

| At the station | At the other end | Kilometres | Rides |
| --- | ---: | ---: | ---: |
| Arielinkatu | Sompasaari | 0.5 | 25,577 |
| Aalto-yliopisto (M), Korkeakouluaukio | Jämeräntaival | 0.8 | 23,366 |
| Leppävaaranaukio | Kössi Koskisen aukio | 1.1 | 11,565 |
| Itämerentori | Salmisaarenranta | 1.1 | 9,044 |
| Itämerentori | Perämiehenkatu | 1.5 | 8,881 |
| Suomenlahdentie | Matinkartanontie | 1.1 | 8,251 |
| Itämerentori | Länsisatamankuja | 1.0 | 8,236 |

## Thirty extra minutes, and nobody new

Until 2023 a pass included half an hour per ride, and the data falls off a cliff at minute thirty. In 2024 the limit moved to sixty.

Rides over half an hour went from 3.1% to 12.2% of the total. The typical ride barely changed, from 10.4 to 11.5 minutes, and the number of rides grew by 1%. The longer limit made people keep the bike longer. It did not bring more people to it. With the usual weather in both years the rides would even have become fewer, by 3%.

## An hour of rain takes almost half the riders

Steady rain costs between 40% and 49% of the rides, whatever the time of the week. In Bergen, which has far more practice, the same rain takes only 27% from the morning commute.

> **How this was measured**
>
> A Poisson model of daily rides with smooth curves for temperature, rain and wind, plus weekday, holidays, fresh snow, clouds and daylight. Every half month of every year gets its own level, so a warm day is only compared with colder days at most two weeks away. Bands are 95 percent intervals that allow for runs of similar days.

## Midsummer empties the city

On the eve of Juhannus Helsinki moves to the lake. 44% of the rides disappear, more than on any other holiday, and the day after stays almost as quiet. May Day hardly dents the total, because the picnic needs a way to get there.

Against a normal day of the same weekday, season and weather, 6 to 10 years each.

* **3 April 2018** (−82%) The first day of the season, under nine centimetres of fresh snow. There were 612 rides anyway.
* **6 June 2019** (30,559 rides) The busiest day of all ten years. A clear Thursday at the start of the holidays, twenty degrees on average and little wind.
* **29 March 2020** (+84%) First spring of the pandemic. For weeks every weekend beats the forecast by half or more. With everything closed, the bike was somewhere to go.
* **26 May 2021** (−45%) 25 millimetres of rain and a hard wind all day.
* **23 July 2022** (+61%) Probably not real. The weather grid has 14 millimetres of rain for that Saturday, and the riders behave as if they never saw it. A cloudburst can miss a city by a few kilometres.
* **23 April 2024** (−66%) Late April, ten centimetres of wet snow. The trams stopped, buses got stuck, and city bikes were no way out either.

## Tell me your hours and I tell you what you are

Nobody told the computer what is near a stand. It only saw when bikes leave and when they arrive, and sorted 453 stands into five groups. One of them is made of late nights: in Kallio and its neighbours 17% of the rides start between nine in the evening and five in the morning.

> **How the groups were made**
>
> K means on the square root of each station's hourly shares: departures and arrivals on workdays, departures on weekends. Five groups were set by hand. The names are mine, given after looking at the map.
>
> The page shows three kinds instead of five. Three is the largest number on which two halves of the weeks agree in all five cities, five shows more of the details.

### Here the map explains the bikes

What lies within 300 metres of a stand, and how far it is from the centre, explains 75% of the difference between busy and quiet stands. In Oslo the same recipe reaches 32%.

The network is the reason. It runs from the cathedral to the suburbs of Espoo, so there is a lot of difference to explain, and 454 stands to learn it from. All numbers come from predictions for stands the model had not seen.

## A good lane is worth a kilometre

The pull of a destination peaks at one kilometre and has halved before two. What is on the way counts just as much: a route with cycling infrastructure from door to door draws 102% more rides than the same distance without any. Beyond the first kilometre and a half that is as good as bringing the destination 1.0 kilometres closer.

Main roads seem to repel, but the data leaves room for doubt there.

> **What this model holds still**
>
> A gravity model with its own size for every origin and every destination, so busy stands cannot pose as good streets. Distance, climb, cycling infrastructure and main roads along the most likely route compete for the rest. Cities also build bike lanes where people already ride, so this is a link, not a promise that a new lane doubles the rides.

## The fastest city is the one at five

Helsinki's bikes count their own metres, so speed is measured here, not guessed. Early on workdays people push 13.4 km/h. On a weekend afternoon they roll at 11.1.

The odometer is also a test for the routes in this project. 82% of the rides are at most 15 percent longer than the route I drew for them.

Hills are small but not free. On slopes of three to four percent the way up takes 27% longer than the way down, and every ten metres of height cost a stand 2.1 points of its balance. Trucks carry between 2 and 7 bikes back for every hundred rides.

## The interesting part

So far this report looked back. From here on it looks ahead: how much of a city's cycling can a model know before it happens? Everything below was learned on older rides and scored on newer ones the models had never seen.

## Where is this bike going?

A bike leaves its stand. Which of the 451 others will it reach? Pick a stand and a time of the week. The lines show where the model sends the bike, the numbers beside the list show where riders really went in September and October 2025.

### Four hundred doors, five guesses

Blind luck would find the right stand among five guesses in 1.1% of the rides. Knowing what usually leaves the stand at that hour, refreshed every night, lifts it to 33%. A neural network that also sees weather, season and distance adds nothing.

Most of what can be known about a rider sits in plain habit. The rest is in the rider's head.

> **How the network works**
>
> Every station gets a short list of numbers for how it behaves as a start and another for how it behaves as an end. The network combines them with time, weather and the way between, and starts from the nightly habit table instead of from zero. How much weight it gets against the table was chosen on weeks before the test.

## How long will it take?

If start and end are known, the ride time is almost settled. One speed for everybody misses the typical ride by 1.8 minutes, the usual time of the pair by 1.6. Trees that also see the hour, the slope and the temperature get it down to 1.4.

What stays unpredictable is the wanderer. About 17% of the rides take twice as long as the way needs: a stop at the kiosk, a detour along the shore.

## How many bikes will leave this stand?

This is the question an operator pays for, and the subject of my thesis. The forecasts are made 1, 3, 6 and 24 hours ahead, hour by hour, and scored on the last five weeks.

### Two graphs, hardly a difference

September and October are moody months. The plain habit of a stand explains 38% of the change, a model that also sees the weather and the last hours 63%. A simpler step takes most of that way: multiply the habit by how busy the last day was, and it explains 59%.

On top of that the graphs add next to nothing. Letting stands listen to the stands they trade bikes with moves the squared error by less than 0.2%, a second graph of the routes between them, with climbs, bike lanes and traffic, by less than 0.1%.

The dashed line marks the ceiling. A stand in Helsinki sees 0.7 rides an hour, so 29% of the change is single people deciding to ride or not. No model can know that.

What the two graphs are, how they learn, and what they say about bike lanes is in the [findings about all five cities](https://github.com/meliharik/nordic-bikes/blob/main/FINDINGS.md#two-graphs-of-the-same-city).

## Where the lane shows its worth

A stand with a long history carries its streets inside its own numbers, and telling a model about bike lanes adds nothing. Rain is the exception. When it pours, stands with more cycling infrastructure around them keep more of their riders: 2.7% more for one typical step, likely between 0.8 and 4.5, with offices, homes and height held still.

Bad weather asks how good the way really is.

## How it was made

The rides are open data of Helsinki Region Transport (HSL) and City Bike Finland: start, end, duration and distance of every trip, without any information about the rider. Weather is hourly from Open Meteo, streets and places are from OpenStreetMap, heights from open terrain tiles.

There is no GPS in this data. Wherever this project speaks of a path, it is the route a careful cyclist would pick between the two stands.

Rides of less than a minute, and rides of less than three minutes back to the same stand, are false starts and were removed. So were rides over three hours and trips to workshop stands.

**From the published files to the rides in this report**

|  |  |
| --- | ---: |
| Rows published | 27,041,535 |
| Published twice | 1,897,978 |
| Test or unknown station | 86,044 |
| False starts | 1,083,483 |
| Longer than three hours | 99,094 |
| Rides kept | 23,874,936 |

> **Three faults in the official files**
>
> April to July 2021 are in the files twice, 1.9 million rows in all. Anyone who adds up that year without looking counts two thirds too many rides.
>
> The files of 2017 lack the last day of every month.
>
> October 2021 has an empty duration column. Start, end and distance are there, so I estimated the duration of these 199,166 rides from the distance and the usual pace on the same pair of stands. The loader in the repository takes it from the two time stamps instead.

## Sources

* Rides: Helsinki Region Transport (HSL) and City Bike Finland, CC BY 4.0. Weather: Open Meteo, CC BY 4.0. Map data: OpenStreetMap contributors, ODbL.
* For the reasons: [the night of the hockey gold](https://www.helsinkitimes.fi/finland/finland-news/domestic/16448-finland-complete-cinderella-story-at-2019-ice-hockey-world-championship.html), [times of the lunar eclipse in Helsinki](https://www.ursa.fi/blogi/zeniitti/2018/07/02/kuunpimennys-27-28-7-2018/), [Vappu in Kaivopuisto](https://www.myhelsinki.fi/en/see-and-do/events/vappu-may-day-celebration-2024), [Flow Festival 2019](https://www.flowfestival.com/en/2019/) and [its two cancelled years](https://www.flowfestival.com/current/uploads/2021/04/Flow-Festival-press-release-27.4.pdf), [Coldplay at the Olympic Stadium](https://news.pollstar.com/2024/08/01/coldplay-set-finnish-ticket-sales-record/), [outdoor parties in the summer of 2020](https://taju.uniarts.fi/bitstreams/eb9430ff-ce99-4365-ac98-8d5e21eabd10/download), the Kallio Block Party in [2019](https://www.hsl.fi/en/traffic-bulletins/2019/bus-routes-23-and-502-diverted-saturday-3-august-kallio-block-party-17814), [2023](https://hsl.fi/en/hsl/news/service-updates/2023/08/bus-and-tram-routes-running-via-hameentie-and-helsinginkatu-to-be-diverted-during-kallio-block-party-on-saturday-5-august) and [2025](https://www.hel.fi/en/news/kallio-block-party-to-affect-traffic-on-saturday-2-august), [the strike of September 2021](https://hel.fi/en/news/the-metro-and-trams-will-not-run-on-thursday-and-friday), [work from home in Finland](https://stat.fi/en/publication/clmysqwjvaohp0cutzds9c72e), [the travel survey of 2023](https://www.espoo.fi/en/news/2024/04/espoo-residents-walk-and-use-public-transport-more), [the longer ride time](https://hel.fi/en/news/the-city-bike-season-begins-on-1-april), [the snow of 23 April 2024](https://www.hsl.fi/en/hsl/news/service-updates/2024/04/major-disruptions-to-public-transport-due-to-weather-conditions).

## All the numbers

### Helsinki by year

| Year | Rides | Stands | Open days | Rides per open day | Median minutes | Rush hour share | Weekend day against workday | Round trips | Rides with the usual weather | Effect of the weather |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 2016 | 367,275 | 46 | 183 | 2,007 | 9.3 | 43% | 66% | 3.2% | 363,000 | +1.2% |
| 2017 | 1,508,638 | 145 | 177 | 8,523 | 10.6 | 43% | 81% | 2.2% | 1,628,000 | −7.3% |
| 2018 | 2,964,886 | 257 | 212 | 13,985 | 10.1 | 43% | 80% | 2.0% | 2,811,000 | +5.5% |
| 2019 | 3,611,363 | 349 | 214 | 16,876 | 9.6 | 43% | 76% | 1.9% | 3,622,000 | −0.3% |
| 2020 | 2,958,178 | 352 | 223 | 13,265 | 11.2 | 38% | 89% | 2.3% | 2,968,000 | −0.3% |
| 2021 | 2,734,224 | 453 | 214 | 12,777 | 10.9 | 37% | 88% | 2.2% | 2,714,000 | +0.7% |
| 2022 | 2,380,137 | 454 | 214 | 11,122 | 10.4 | 40% | 81% | 2.0% | 2,395,000 | −0.6% |
| 2023 | 2,452,365 | 453 | 214 | 11,460 | 10.3 | 40% | 78% | 2.0% | 2,436,000 | +0.7% |
| 2024 | 2,479,515 | 452 | 214 | 11,586 | 11.3 | 41% | 78% | 3.1% | 2,361,000 | +5.0% |
| 2025 | 2,418,355 | 451 | 214 | 11,301 | 11.5 | 41% | 81% | 3.2% | 2,429,000 | −0.4% |

### Rides at each temperature, compared with 15 °C

|  | Helsinki |
| --- | ---: |
| −5 °C |  |
| 0 °C | −46% |
| 5 °C | −29% |
| 10 °C | −16% |
| 15 °C | 0% |
| 20 °C | +14% |
| 24 °C | +21% |

### Change of rides in a rainy hour

|  | Helsinki, light | Helsinki, steady | Helsinki, heavy |
| --- | ---: | ---: | ---: |
| workday 7 to 9 | −20% | −40% | −43% |
| workday 10 to 14 | −18% | −45% | −54% |
| workday 15 to 18 | −21% | −44% | −48% |
| workday 19 to 23 | −31% | −49% | −53% |
| weekend 11 to 18 | −22% | −48% | −58% |

### Holidays, against a normal day of the same weekday, season and weather

|  | Helsinki |
| --- | ---: |
| Ascension Day | −17% |
| Easter Monday | −26% |
| Easter Sunday | −14% |
| Good Friday | −21% |
| May Day | −8% |
| Midsummer Day | −35% |
| Midsummer Eve | −44% |
| Pentecost | +9% |

### What the way between two stands does to the number of rides

With the 95 percent range.

|  | Helsinki |
| --- | ---: |
| Cycling infrastructure all the way | +102% (+75% to +133%) |
| Main road all the way | −34% (−58% to +6%) |
| Ten metres more of climbing and descending | −5% (−6% to −4%) |

### Hills, trucks, wandering, surroundings

|  | Helsinki |
| --- | ---: |
| Balance lost per ten metres of height, points | 2.1 |
| Bikes moved by truck per 100 rides, at least | 2.2 |
| and at most | 6.9 |
| Rides that wander | 17% |
| Station demand explained by surroundings | 75% |

### Helsinki: what surrounds the busy stands

Change in rides for one typical step up in each feature.

|  | Effect | 95 percent range |
| --- | ---: | ---: |
| Distance from the centre | −39% | −44% to −36% |
| Cafes and restaurants | +22% | +12% to +36% |
| Height above sea | −22% | −26% to −16% |
| Shops | +19% | +9% to +29% |
| Train or metro stop | +10% | +4% to +17% |
| Sports halls and gyms | +10% | +4% to +14% |
| Beaches and marinas | +8% | +3% to +13% |
| Other stations within 500 m | −7% | −12% to −2% |
| Cinemas, theatres, libraries | +7% | −1% to +16% |
| Schools | +7% | +2% to +12% |
| Hotels and sights | −7% | −12% to 0% |
| Offices | +7% | −1% to +14% |

### Where is this bike going?

Right at the first guess / among the first five.

|  | Helsinki |
| --- | ---: |
| random guess | 0.2% / 1.1% |
| most popular station | 2.1% / 7.0% |
| habit of the origin | 11.3% / 29.0% |
| habit at this moment | 12.5% / 31.8% |
| habit, updated nightly | 12.9% / 32.8% |
| habit and network | 12.8% / 32.8% |
| test rides | 509,106 |

### How long will the ride take? Typical miss in minutes

|  | Helsinki |
| --- | ---: |
| one speed for everybody | 1.79 |
| usual time of the pair | 1.59 |
| boosted trees | 1.41 |

### How many bikes will leave each stand? Explained change

|  | Helsinki |
| --- | ---: |
| same hour last week | 20.2% |
| usual level | 38.2% |
| usual level, scaled by the last day | 58.9% |
| boosted trees | 62.7% |
| network, no graph | 62.7% |
| station graph | 62.8% |
| station and route graph | 62.7% |
| two graphs, streets hidden | 62.8% |
| two graphs, streets shuffled | 62.7% |
| ceiling | 70.5% |

Both graphs, by how far ahead:

|  | Helsinki |
| --- | ---: |
| 1 hour | 63.9% |
| 3 hours | 63.0% |
| 6 hours | 62.1% |
| 24 hours | 61.9% |

Reduction of the squared error, with the 95 percent range from drawing whole test days again:

|  | Helsinki |
| --- | ---: |
| station graph, against network, no graph | +0.15% (−0.32% to +0.61%) |
| station and route graph, against station graph | −0.05% (−0.15% to +0.05%) |
| station and route graph, against network, no graph | +0.10% (−0.37% to +0.55%) |
| station and route graph, against two graphs, streets hidden | −0.01% (−0.02% to 0.00%) |
| station and route graph, against two graphs, streets shuffled | 0.00% (−0.01% to 0.00%) |
| station and route graph, against boosted trees | +0.16% (−0.47% to +0.82%) |
| boosted trees, against usual level | +39.63% (+32.10% to +47.03%) |

### The same contest in early summer: explained change

Five weeks until the middle of June, Helsinki until 2025-06-15.

|  | Helsinki |
| --- | ---: |
| same hour last week | 38.1% |
| usual level | 57.2% |
| usual level, scaled by the last day | 60.6% |
| boosted trees | 66.2% |
| network, no graph | 66.3% |
| station graph | 66.6% |
| station and route graph | 66.6% |
| two graphs, streets hidden | 66.6% |
| ceiling | 80.2% |

Reduction of the squared error in early summer, with the 95 percent range from drawing whole test days again:

|  | Helsinki |
| --- | ---: |
| station graph, against network, no graph | +0.85% (−0.16% to +1.77%) |
| station and route graph, against station graph | +0.03% (−0.24% to +0.29%) |
| station and route graph, against network, no graph | +0.88% (+0.05% to +1.62%) |
| station and route graph, against two graphs, streets hidden | −0.01% (−0.03% to 0.00%) |
| station and route graph, against boosted trees | +1.14% (−1.29% to +2.96%) |
| boosted trees, against usual level | +20.96% (+17.04% to +24.82%) |

### What each piece of knowledge adds, one day ahead

Points of explained change on top of the line before. In brackets the 95 percent range of the squared error that it removes.

|  | Helsinki |
| --- | ---: |
| the habit alone explains | 38.2% |
| the last hours and days | +21.3 (+28.6% to +39.6%) |
| the calendar | +0.5 (+0.6% to +1.9%) |
| the weather | +1.9 (+1.2% to +9.6%) |
| what is around | 0.0 (−0.2% to +0.1%) |

### How well can a stand without a past be guessed?

Explained difference between stands the model has never seen, as one kind of knowledge after another is added.

|  | Helsinki |
| --- | ---: |
| place in the city | 61.5% |
| what is around | 75.6% |
| the streets | 76.2% |
| the streets, shuffled | 75.4% |
| added by the streets, points | +0.6 (0.0 to +1.1) |
