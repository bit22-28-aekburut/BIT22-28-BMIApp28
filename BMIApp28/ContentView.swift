//
//  ContentView.swift
//  BMIApp28
//
//  Created by USER922-28 on 22/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State var weight = ""
    @State var height = ""

    @State var result:Double = 0
    @State var reusltText = ""
    
    
    func CalBMI(){
        let w = Double(weight) ?? 0
        let h    = Double(height) ?? 0
        var hm:Double = 0
        hm = h/100
        
        
        result = w/(hm*hm)
        if(result < 18.5){
            reusltText = "ผอม"
        }else if(result < 22.99){
            reusltText = "ปกติ"
        }else if(result < 24.99){
            reusltText = "ท้วม"
        }else if(result < 29.99){
            reusltText = "อ้วน"
        }else if(result < 39.99){
            reusltText = "อ้วนมาก"
        }else if(result > 40){
            reusltText = "อ้วนมากๆ"
        }
        
    }
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue,.pink], startPoint: .top, endPoint: .bottom)                .ignoresSafeArea()
            VStack {
                Text("BMI Calculator")
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("คำนวณดัชนีมวลกาย")
                    .foregroundStyle(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                HStack {
                    Text("น้ำหนัก (kg)")
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกน้ำหนัก", text: $weight)
                        .padding()
                        .background(.white)
                        .cornerRadius(12)
                }
                HStack {
                    Text("ส่วนสูง (cm)")
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกส่วนสูง", text: $height)
                        .padding()
                        .background(.white)
                        .cornerRadius(12)
                }
                Button(action: {
                    CalBMI()
                }, label: {
                    Text("คำนวณBMI")
                        .padding()
                        .frame(maxWidth: .infinity)
                }).buttonStyle(.borderedProminent)
                
                
                VStack{
                    Text("ผลลัพธ์")
                        .foregroundStyle(.white)
                    Text("\(result)")
                        .foregroundStyle(.white)
                        .font(.title)
                    Text("\(reusltText)")
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                }
                .padding()
                .background(.blue)
                .cornerRadius(12)
                VStack{
                    Text("เกณฑ์การแปลผล")
                        .foregroundStyle(.white)
                        .font(.title2)
                    
                }
                HStack{
                    VStack{
                        Text("< 18.5 ")
                        Text("< 18.5-22.99 ")
                        Text("< 23-24.99 ")
                        Text("25-29.99")
                        Text("< 30-39.99 ")
                        Text(">40")
                        
                    }
                    .foregroundStyle(.white)
                    .font(.title3)
                    VStack{
                        Text("ผอม")
                        Text("ปกติ")
                        Text("ท้วม")
                        Text("อ้วน")
                        Text("อ้วนมาก")
                        Text("อ้วนมากๆ")
                    }
                    .foregroundStyle(.white)
                    .font(.title3)
                    VStack{
                        Text("+")
                        Text("น้อย")
                        Text("+")
                        Text("+++")
                        Text("+++")
                        Text("++++")
                    }
                    .foregroundStyle(.white)
                    .font(.title3)
                    
                }.padding()
                    .frame(maxWidth: .infinity)
                    .background(.white.opacity(0.5))
                    .cornerRadius(30)
                
            }
               
        }
    }
}

#Preview {
    ContentView()
}
