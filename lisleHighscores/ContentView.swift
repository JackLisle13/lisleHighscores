//
//  ContentView.swift
//  lisleHighscores
//
//  Created by JACKSON LISLE on 2/3/26.
//

import SwiftUI
import FirebaseCore
import FirebaseDatabase
import FirebaseAuth

struct ContentView: View {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    var ref = Database.database().reference()
    
    @State var name = ""
    @State var favNum = ""
    @State var favColor = ""
    @State var people: [Person] = []

    var body: some View {
        VStack {
            Text("Favorites")
                .font(.largeTitle)
            
            Spacer()
            
            VStack{
                TextField("Name", text: $name)
                    .textFieldStyle(.roundedBorder)
                TextField("Favorite Number", text: $favNum)
                    .textFieldStyle(.roundedBorder)
                TextField("Favorite Color", text: $favColor)
                    .textFieldStyle(.roundedBorder)
            }
            .padding(20)
            .background(
                Color(red: 0.83, green: 0.8, blue: 0.8)
            )
           
                
            Button("Save Favorites"){
                if let n = Int(favNum){
                    let temp = Person(name: name, favNum: n, favColor: favColor)
                    temp.saveToFirebase()
                }
            }
            
            List{
                ForEach(people, id: \.key) { p in
                    Text("Name: \(p.name) \n Favorite Number:\(p.favNum) \n Favorite Color:\(p.favColor)")
                }
            }
            
            
        }
        .onAppear(){
            fireBaseRead()
        }
        
        
    }
    
    
    func fireBaseRead(){
        ref.child("people").observe(.childAdded, with: { (snapshot) in
            
            let dict = snapshot.value as! [String:Any]

            let p = Person(dict: dict)
            p.key = snapshot.key
           
            if !(people.contains(where: { $0.key == p.key })) {
                people.append(p)
            }

               
            
        })
    }
    
}

#Preview {
    ContentView()
}
