import SwiftUI

struct ContentView: View {

    @State private var isNight = false
    @State private var selectedCity = "Hyderabad"

    let cities = ["Hyderabad", "Vijayawada", "Bhimavaram", "Vishaka", "Narsapuram"]

    var body: some View {

        NavigationStack {

            ZStack {
//this is the demo app i created
                backgroundColor

                VStack(spacing: 20) {

                    Text(selectedCity)
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.white)

                    Picker("city", selection: $selectedCity) {
                        ForEach(cities, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.menu)
                    .tint(.white)

                       
                    Text(Date(), style: .date)
                        .foregroundColor(.white)
                
                  
                   

                    Image(systemName: isNight ? "moon.stars.fill" : "cloud.sun.fill")
                        .symbolRenderingMode(.multicolor)
                        .font(.system(size: 100))
                        .scaleEffect(isNight ? 1.1 : 1.0)
                        .animation(.easeInOut(duration: 0.5), value: isNight)

                    Text(isNight ? "22°C" : "34°C")
                        .font(.system(size: 50))
                        .foregroundColor(.white)

                    Text(isNight ? "Clear Night" : "Sunny Day")
                        .foregroundColor(.white)

                    HStack(spacing: 40) {

                        VStack {
                            Image(systemName: "wind")
                            Text(isNight ? "16 km/h" : "12 km/h")
                        }

                        VStack {
                            Image(systemName: "drop.fill")
                            Text(isNight ? "63%" : "39%")
                        }
                    }
                    .foregroundColor(.white)

                    Text("3 Day Forecast")
                        .font(.title2)
                        .foregroundColor(.white)

                    HStack(spacing: 25) {

                        ForecastView(
                            day: "Mon",
                            icon: "sun.max.fill",
                            temp: "34°"
                        )

                        ForecastView(
                            day: "Tue",
                            icon: "cloud.fill",
                            temp: "31°"
                        )

                        ForecastView(
                            day: "Wed",
                            icon: "cloud.rain.fill",
                            temp: "28°"
                        )
                        
                    }
                
                    

                    Button(isNight ? "Day Weather" : "Night Weather") {

                        withAnimation {
                            isNight.toggle()
                        }
                    }
                    .padding()
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(20)

                    NavigationLink("Next Screen") {
                        DetailView()
                    }
                    .padding()
                    .background(Color.black)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding()
            }
            .ignoresSafeArea()
        }
    }

    var backgroundColor: some View {

        LinearGradient(
            colors: isNight
            ? [.black, .gray]
            : [.indigo, .cyan],
            startPoint: .top,
            endPoint: .bottom
        )
    }
}

struct ForecastView: View {

    let day: String
    let icon: String
    let temp: String

    var body: some View {

        VStack(spacing: 10) {

            Text(day)

            Image(systemName: icon)

            Text(temp)
        }
        .foregroundColor(.white)
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(15)
    }
}

struct DetailView: View {

    var body: some View {

        ZStack {

            LinearGradient(
                colors: [.purple, .indigo],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 30) {

                Text("To Get More Click The Link")
                    .font(.largeTitle)
                    .foregroundColor(.white)

                NavigationLink {

                    DragonView()

                } label: {

                    Label(
                        "The Link",
                        systemImage: "link.badge.plus"
                    )
                    .font(.title)
                    .padding()
                    .background(Color.black)
                    .foregroundColor(.white)
                    .cornerRadius(20)
                }
            }
        }
    }
}

struct DragonView: View {

    @AppStorage("dragonVisits")
    private var dragonVisits = 0

    @State private var rotateDragon = false

    var body: some View {

        ZStack {

            LinearGradient(
                colors: [.red, .orange],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {

                Text("Thanks For Visiting Our App")
                    .font(.largeTitle)
                    .bold()

                Text("Visits: \(dragonVisits)")
                    .font(.title2)

                Text("🐉")
                    .font(.system(size: 250))
                    .rotationEffect(
                        .degrees(rotateDragon ? 10 : -10)
                    )
                    .animation(
                        .easeInOut(duration: 1)
                            .repeatForever(),
                        value: rotateDragon
                    )
                    .onTapGesture {
                        dragonVisits += 1
                    }

                Text("Tap The Dragon!")
                    .font(.title2)

                Button("Reset Visits") {
                    dragonVisits = 0
                }
                .padding()
                .background(Color.black)
                .foregroundColor(.white)
                .cornerRadius(15)
            }
            .onAppear {
                rotateDragon = true
            }
        }
    }
}

#Preview {
    ContentView()
}
