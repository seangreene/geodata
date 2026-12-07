##set your working directory!

##If you're having trouble with the geometry, try: st_make_valid()

##Uncomment to install!
#install.packages("nhdplusTools", dependencies = TRUE)
#install.packages("sf", dependencies = TRUE)
#install.packages("tigris", dependencies = TRUE)

library(nhdplusTools)
library(sf)

##Choose the HU4 subregion to download.
##Visit https://usgs.maps.arcgis.com/apps/MapTools/index.html?appid=41a5c2ca49bd4a83b239450e61022d53
##and then click on an area to see the code for the subregion.
##Make sure you higlight an HU4 subregion! Use that code only.
which_one <- "1207"
#dir.create("data",showWarnings = FALSE)

##For your real data, you would download the NHDPlus HR data using the code below.
#nhd_dir <- paste0(getwd(), "/data")
#download_nhdplushr(nhd_dir, which_one)

##But we will use toy data that is smaller in spatial extent.

##For your real data, you would run this code to pull up the flowline data:
#flowline <- st_zm(st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDFlowline"))
#plot(st_geometry(flowline))
#st_write(flowline, paste0("flowline_", which_one, ".gpkg"), append = FALSE)

##But we will pull up the toy data instead:
flowline <- st_read("flowline_toy.gpkg")

##Let's look at it
plot(st_geometry(flowline))

##For your real data, you would run this code to pull up the waterbody data:
#waterbody <- st_zm(st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDWaterbody"))
#plot(st_geometry(waterbody))
#st_write(waterbody, paste0("waterbody_", which_one, ".gpkg"), append = FALSE)

##But we will pull up the toy data instead:
waterbody <- st_read("waterbody_toy.gpkg")

##Let's look at it
plot(st_geometry(waterbody))

##for your real data, if you want to see the available layers and databases within the
##geodatabase, you would use this code:
#st_layers(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"))

##For your real data, you would import the databases this way:
#DivFracMP <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusDivFracMP")
#EROMMA <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusEROMMA")
#EROMQAMA <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusEROMQAMA")
#FlowlineVAA <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusFlowlineVAA")
#IncrLat <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrLat")
#IncrPrecipMM01 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrPrecipMM01")
#IncrPrecipMM02 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrPrecipMM02")
#IncrPrecipMM03 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrPrecipMM03")
#IncrPrecipMM04 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrPrecipMM04")
#IncrPrecipMM05 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrPrecipMM05")
#IncrPrecipMM06 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrPrecipMM06")
#IncrPrecipMM07 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrPrecipMM07")
#IncrPrecipMM08 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrPrecipMM08")
#IncrPrecipMM09 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrPrecipMM09")
#IncrPrecipMM10 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrPrecipMM10")
#IncrPrecipMM11 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrPrecipMM11")
#IncrPrecipMM12 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrPrecipMM12")
#IncrROMA <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrROMA")
#IncrTempMM01 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrTempMM01")
#IncrTempMM02 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrTempMM02")
#IncrTempMM03 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrTempMM03")
#IncrTempMM04 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrTempMM04")
#IncrTempMM05 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrTempMM05")
#IncrTempMM06 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrTempMM06")
#IncrTempMM07 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrTempMM07")
#IncrTempMM08 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrTempMM08")
#IncrTempMM09 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrTempMM09")
#IncrTempMM10 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrTempMM10")
#IncrTempMM11 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrTempMM11")
#IncrTempMM12 <- st_read(paste0(getwd(), "/data/", substr(which_one, 1, 2), "/NHDPLUS_H_", which_one, "_HU4_GDB.gdb"), layer = "NHDPlusIncrTempMM12")

##But we will be importing our toy data:

DivFracMP <- read.csv("DivFracMP.csv", as.is = TRUE)
EROMMA <- read.csv("EROMMA.csv", as.is = TRUE)
EROMQAMA <- read.csv("EROMQAMA.csv", as.is = TRUE)
FlowlineVAA <- read.csv("FlowlineVAA.csv", as.is = TRUE)
IncrLat <- read.csv("IncrLat.csv", as.is = TRUE)
IncrPrecipMM01 <- read.csv("IncrPrecipMM01.csv", as.is = TRUE)
IncrPrecipMM02 <- read.csv("IncrPrecipMM02.csv", as.is = TRUE)
IncrPrecipMM03 <- read.csv("IncrPrecipMM03.csv", as.is = TRUE)
IncrPrecipMM04 <- read.csv("IncrPrecipMM04.csv", as.is = TRUE)
IncrPrecipMM05 <- read.csv("IncrPrecipMM05.csv", as.is = TRUE)
IncrPrecipMM06 <- read.csv("IncrPrecipMM06.csv", as.is = TRUE)
IncrPrecipMM07 <- read.csv("IncrPrecipMM07.csv", as.is = TRUE)
IncrPrecipMM08 <- read.csv("IncrPrecipMM08.csv", as.is = TRUE)
IncrPrecipMM09 <- read.csv("IncrPrecipMM09.csv", as.is = TRUE)
IncrPrecipMM10 <- read.csv("IncrPrecipMM10.csv", as.is = TRUE)
IncrPrecipMM11 <- read.csv("IncrPrecipMM11.csv", as.is = TRUE)
IncrPrecipMM12 <- read.csv("IncrPrecipMM12.csv", as.is = TRUE)
IncrROMA <- read.csv("IncrROMA.csv", as.is = TRUE)
IncrTempMM01 <- read.csv("IncrTempMM01.csv", as.is = TRUE)
IncrTempMM02 <- read.csv("IncrTempMM02.csv", as.is = TRUE)
IncrTempMM03 <- read.csv("IncrTempMM03.csv", as.is = TRUE)
IncrTempMM04 <- read.csv("IncrTempMM04.csv", as.is = TRUE)
IncrTempMM05 <- read.csv("IncrTempMM05.csv", as.is = TRUE)
IncrTempMM06 <- read.csv("IncrTempMM06.csv", as.is = TRUE)
IncrTempMM07 <- read.csv("IncrTempMM07.csv", as.is = TRUE)
IncrTempMM08 <- read.csv("IncrTempMM08.csv", as.is = TRUE)
IncrTempMM09 <- read.csv("IncrTempMM09.csv", as.is = TRUE)
IncrTempMM10 <- read.csv("IncrTempMM10.csv", as.is = TRUE)
IncrTempMM11 <- read.csv("IncrTempMM11.csv", as.is = TRUE)
IncrTempMM12 <- read.csv("IncrTempMM12.csv", as.is = TRUE)

##Now merge the databases with NHDFlowline
flowline_merge1 <- merge(flowline, DivFracMP, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge2 <- merge(flowline_merge1, EROMMA, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge3 <- merge(flowline_merge2, EROMQAMA, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge4 <- merge(flowline_merge3, FlowlineVAA, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge5 <- merge(flowline_merge4, IncrLat, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge6 <- merge(flowline_merge5, IncrPrecipMM01, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge7 <- merge(flowline_merge6, IncrPrecipMM02, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge8 <- merge(flowline_merge7, IncrPrecipMM03, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge9 <- merge(flowline_merge8, IncrPrecipMM04, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge10 <- merge(flowline_merge9, IncrPrecipMM05, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge11 <- merge(flowline_merge10, IncrPrecipMM06, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge12 <- merge(flowline_merge11, IncrPrecipMM07, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge13 <- merge(flowline_merge12, IncrPrecipMM08, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge14 <- merge(flowline_merge13, IncrPrecipMM09, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge15 <- merge(flowline_merge14, IncrPrecipMM10, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge16 <- merge(flowline_merge15, IncrPrecipMM11, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge17 <- merge(flowline_merge16, IncrPrecipMM12, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge18 <- merge(flowline_merge17, IncrROMA, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge19 <- merge(flowline_merge18, IncrTempMM01, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge20 <- merge(flowline_merge19, IncrTempMM02, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge21 <- merge(flowline_merge20, IncrTempMM03, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge22 <- merge(flowline_merge21, IncrTempMM04, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge23 <- merge(flowline_merge22, IncrTempMM05, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge24 <- merge(flowline_merge23, IncrTempMM06, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge25 <- merge(flowline_merge24, IncrTempMM07, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge26 <- merge(flowline_merge25, IncrTempMM08, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge27 <- merge(flowline_merge26, IncrTempMM09, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge28 <- merge(flowline_merge27, IncrTempMM10, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge29 <- merge(flowline_merge28, IncrTempMM11, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)
flowline_merge30 <- merge(flowline_merge29, IncrTempMM12, by.x = "NHDPlusID", by.y = "NHDPlusID", all.x = TRUE)

##Write to file so you don't lose your work
st_write(flowline_merge30, paste0("flowline_", which_one, "_toy_merged.gpkg"), append = FALSE)

##Transform flowline and waterbody to a geographic coordinate system (optional)

##In our case, we will use:
##UTM zone 14 North (EPSG code 26914)
##This projection uses meters as the units. This is important!
##Best to use a projection that has meters as units.
##Projections are beyond the scope of this tutorial, but you can find the EPSG code
##for your projection by starting here: https://guides.library.duke.edu/r-geospatial/CRS
##and clicking on the tab "EPSG codes for CRS's"
##Anyway, back to our example. 
##We are transforming our data into UTM zone 14 North (EPSG code 26914)

flowline_transform <- st_transform(flowline_merge30, 26914)
waterbody_transform <- st_transform(waterbody, 26914)

##But the NHDFlowline data is only found along one-dimensional lines that go through 
##the centers of the streams!
##Let's buffer the NHDFlowline data to 100 meters to encompass the stream channel
##and the floodplain. You could instead use a different buffering distance if desired.
flowline_transform_buffer <- st_buffer(flowline_transform, dist = 100)

##Let's look at it
plot(st_geometry(flowline_transform_buffer))

##Write to file so you don't lose your work
st_write(flowline_transform_buffer, paste0("flowline_transform_buffer_", which_one, "_toy.gpkg"), append = FALSE)

##Now let's buffer the waterbodies (although this is optional since they're already
##two-dimensional polygons)
waterbody_transform_buffer <- st_buffer(waterbody_transform, dist = 100)

##Let's look at it
plot(st_geometry(waterbody_transform_buffer))

##Write to file so you don't lose your work
st_write(waterbody_transform_buffer, paste0("waterbody_transform_buffer_", which_one, "_toy.gpkg"), append = FALSE)

##Next we will join the waterbody geometry to the merged shape file (this is optional).
##We will use the buffered data.
colnames(waterbody_transform_buffer)[which(colnames(waterbody_transform_buffer) == "geom")] <- "geometry"
st_geometry(waterbody_transform_buffer) <- "geometry"
coladd1 <- setdiff(colnames(flowline_transform_buffer), colnames(waterbody_transform_buffer))
waterbody_coladd <- matrix(NA, nrow = nrow(waterbody_transform_buffer), ncol = length(coladd1))
colnames(waterbody_coladd) <- coladd1
waterbody2 <- cbind(waterbody_coladd, waterbody_transform_buffer)
coladd2 <- setdiff(colnames(waterbody_transform_buffer), colnames(flowline_transform_buffer))
flowline_coladd <- matrix(NA, nrow = nrow(flowline_transform_buffer), ncol = length(coladd2))
colnames(flowline_coladd) <- coladd2
flowline2 <- cbind(flowline_coladd, flowline_transform_buffer)
flowline2 <- flowline2[,colnames(waterbody2)]
flowline_waterbody_join <- rbind(flowline2, waterbody2)

##Let's look at it
plot(st_geometry(flowline_waterbody_join))

##Write to file so you don't lose your work
st_write(flowline_waterbody_join, paste0("flowline_waterbody_join_", which_one, "_toy.gpkg"), append = FALSE)