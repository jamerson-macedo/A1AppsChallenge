import SwiftUI

struct PersonRow: View {
    let person: Person

    var body: some View {
        ZStack {

            HStack(spacing: 12) {
                Spacer().frame(width: 110)

                VStack(alignment: .leading, spacing: 10) {
                    Text(person.name)
                        .font(.title2)
                        .bold()
                        .lineLimit(1)
               
                    Text(person.email)
                        .font(.subheadline)
                        .foregroundColor(.black)
                    Text(person.dob)
                        .font(.subheadline)
                        .foregroundColor(.red)

                    HStack {
                        Text("Age \(person.age)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        Spacer()

                        Text("Chat")
                            .font(.subheadline)
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 6)
                            .background(
                                LinearGradient(
                                    colors: [.pink, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .clipShape(Capsule())
                    }
                    Spacer()
                }
                .padding(.vertical, 12)
                .padding(.trailing, 12)
            }
            .frame(height: 150)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(color: .pink.opacity(0.3), radius: 10, x: 0, y: 6)


            AsyncImage(url: URL(string: person.image)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(width: 110, height: 140)
                        .offset(x: -140, y: -10)
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 110, height: 140)
                        .clipShape(RoundedRectangle(cornerRadius: 5))
                        .shadow(radius: 3)
                        .offset(x: -140, y: -10)
                    
                case .failure:
                    Image(systemName: "person.crop.square")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 110, height: 140)
                        .foregroundStyle(.secondary)
                        .clipShape(RoundedRectangle(cornerRadius: 5))
                        .shadow(radius: 3)
                        .offset(x: -140, y: -10)
                @unknown default:
                    EmptyView()
                }
            }
        }.padding(.top)
      

    }
}

#Preview {
    PersonRow(
        person: Person(
            image: "https://cdn.jsdelivr.net/gh/faker-js/assets-person-portrait/female/512/1.jpg",
            email: "jamerson@email.com",
            name: "Jamerson Macedo",
            age: 29,
            dob: "1965-06-22"
        )
    )
}
