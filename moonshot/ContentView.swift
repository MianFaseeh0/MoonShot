
import SwiftUI


struct ContentView: View {
    let astronaut : [String: Astronaut] = Bundle.main.decode("astronauts.json")
    let missions: [Mission] = Bundle.main.decode("missions.json")
    
    let column = [GridItem(.adaptive(minimum: 180))]
    var body : some View{
        NavigationStack{
            ScrollView{
                LazyVGrid(columns: column){
                    ForEach(missions) { mission in
                        NavigationLink {
                            detail_view(mission: mission, astronauts: astronaut)
                        } label: {
                            VStack{
                                Image(mission.image)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 100, height: 100)
                                
                                VStack{
                                    Text(mission.displayName)
                                        .font(.title2)
                                        .fontWeight(.semibold)
                                        .foregroundStyle(.white)
                                    Text(mission.formattedDate)
                                        .font(.subheadline)
                                        .fontWeight(.regular)
                                        .foregroundStyle(.white.opacity(0.4))
                                }
                                .padding(.vertical)
                                .frame(maxWidth: .infinity,)
                                .background(.lightBackGroundColor)
                            }
                            .padding(.top)
                            .clipShape(.rect(cornerRadius: 10))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                       .stroke(.lightBackGroundColor))
                        }
                        
                    }
                }
                .background(.darkBackGroundColor)
                .padding([.horizontal, .vertical])
            }
            .navigationTitle("Moon Missions")
            .background(.darkBackGroundColor)
            .preferredColorScheme(.dark)

        }
        
    }
    
}
#Preview {
    ContentView()
}
