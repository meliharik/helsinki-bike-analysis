# Helsinki by city bike

[![A yellow city bike in Helsinki](docs/cover.jpg)](https://meliharik.github.io/helsinki-bike-analysis/)

23.9 million rides in Helsinki and Espoo since 2016: a city's diary kept by its bike stands, a morning that never came back, two days without a metro, and how much of tomorrow a model can see.

**[Open the page](https://meliharik.github.io/helsinki-bike-analysis/)** or read [all findings with the numbers behind them](FINDINGS.md).

This project belongs to [Nordic bikes](https://github.com/meliharik/nordic-bikes), next to [Norway](https://github.com/meliharik/norway-bike-analysis) and [Tartu](https://github.com/meliharik/tartu-bike-analysis).

## Some of what came out

* **The diary.** A search for stands that are suddenly full found the night of the hockey gold in 2019, the lunar eclipse of 2018, every Vappu picnic and four nights of Coldplay. It also finds the Kallio Block Party, which moves every year. In the three years I could check, the bikes had the right address.
* **The morning.** At stands open in both years, workday rides between six and nine fell by 52 percent from 2019 to 2023, evening rides by 37. In Oslo it was the other way around.
* **The strike.** When metro and trams stood still on 16 and 17 September 2021, the city made 30 and 38 percent more rides than season and weather would give. Hops under a kilometre became fewer, rides over two kilometres grew by about half.
* **The clock tells what is around.** Sorted by their hours alone, the 453 stands fall into three kinds: offices and stations, homes, and free time with late nights. Around the first kind there are four times as many offices as around the others.
* **The last kilometre.** One stand in five is at a metro or train station, and 54 percent of the rides touch one. All ten of the busiest pairs have a station at exactly one end.
* **Thirty extra minutes.** Since 2024 a ride may take 60 minutes instead of 30. Rides over half an hour went from 3 to 12 percent of the total. The number of rides grew by 1 percent, and with the usual weather in both years it would have fallen by 3.
* **Weather of a year.** The cold summer of 2017 cost 7 percent of the rides, the hot one of 2018 gave 5. The fall of a third since 2019 has nothing to do with it.
* **Bike lanes.** At the same distance a route with cycling infrastructure all the way draws twice as many rides. In steady rain, stands with more of it around keep more of their riders.
* **Forecast.** Hour by hour and up to a day ahead, a trained model explains 63 percent of the change at single stands. The plain habit of a stand explains 38, and 59 when it is multiplied by how busy the last day was. Chance alone sets a ceiling of 71. Two graphs of stands and routes take off 0.1 percent of the error in autumn and 0.9 in early summer, the street details nothing in either. That question belongs to my master's thesis and has [its own page](https://meliharik.github.io/nordic-bikes/thesis/), in plain words and in technical ones.

## Three faults in the official files

1. April to July 2021 are published twice, 1.9 million rows in all.
2. The files of 2017 lack the last day of every month.
3. October 2021 has an empty duration column. The loader takes the duration from the two time stamps. For the published numbers it was estimated from the distance and the usual pace of the same pair of stands, because only distances were at hand. This touches 0.8 percent of the rides and no forecast.

## What is in here

| Folder | Content |
| --- | --- |
| `docs/` | The page, served by GitHub Pages, with the table behind every chart in `docs/data` |
| `results/` | Every number of the study as JSON, with Oslo, Bergen and Trondheim for comparison |
| `FINDINGS.md` | Everything that was found, in words, and the numbers behind it |
| `run.sh` | From the published files to the page |

The analysis itself is the Python package [`bikelab`](https://github.com/meliharik/nordic-bikes/tree/main/bikelab), which all projects share.

## Run it yourself

```bash
./run.sh
```

It downloads the rides (27 million rows), the weather and the street map, runs every analysis and builds the page. Plan for Python 3.11 and Node 22 or newer, 8 GB of memory and an evening. Everything except the forecast takes less than an hour.

## Data

| Source | What | Licence |
| --- | --- | --- |
| [Helsinki Region Transport](https://www.hsl.fi/en/hsl/open-data) and City Bike Finland | Start, end, duration and distance of every ride | CC BY 4.0 |
| [Open Meteo](https://open-meteo.com) | Hourly weather | CC BY 4.0 |
| [OpenStreetMap](https://www.openstreetmap.org/copyright) | Streets, places, buildings, water | ODbL |

The data has no information about riders and no GPS. A path on the map is the route a careful cyclist would pick between two stands.

The code is under the MIT licence. It does not cover the photos on the page, [their authors and licences](https://github.com/meliharik/nordic-bikes/blob/main/site/photos/README.md) are listed one by one.
