//
//  ProductDetailView.swift
//  ManicaGroceries
//
//  Created by Manyuchi, Carrington C on 2025/08/16.
//

import SwiftUI

struct ProductDetailView: View {
    @State private var isExapanded = true
    @State private var value = 0
    
    var body: some View {
        VStack {
                Image("apple_red")
                    .resizable()
                    .scaledToFit()
                    .padding(.vertical)
                    .background(
                        Color.gray
                            .opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10)
                    )
                
                VStack {
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Natural Red Apple")
                                .font(.title)
                                .fontWeight(.semibold)
                            
                            Text("1kg, Priceg")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        
                        Image("fav")
                            .resizable()
                            .frame(width: 30, height: 30)
                    }
                    
                    HStack {
                        HStack(spacing: 20) {
                            //MARK: - Decrement button
                            Button(action: {
                                if value > 0 { value -= 1 }
                            }) {
                                Text("–")
                                    .font(.title)
                                    .foregroundColor(.gray)
                            }
                            
                            //MARK: - Value in circle
                            Text("\(value)")
                                .font(.title2)
                                .frame(width: 44, height: 44)
                                .background(Circle().stroke(Color.gray, lineWidth: 1))
                                .foregroundColor(.black)
                            
                            //MARK: - Increment button
                            Button(action: {
                                value += 1
                            }) {
                                Text("+")
                                    .font(.title)
                                    .foregroundColor(.green)
                            }
                        }
                        
                        Spacer()
                        Text("$4.99")
                    }
                    .padding(.vertical)
                    .padding(.bottom)
                    
                    HStack {
                        DisclosureGroup(isExpanded: $isExapanded) {
                            Text("Apples Are Nutritious. Apples May Be Good For Weight Loss. Apples May Be Good For Your Heart. As Part Of A Healthful And Varied Diet. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam auctor quam id massa faucibus dignissim.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .fontWeight(.light)
                        } label: {
                            Text("Product Detail")
                                .font(.headline)
                                .foregroundColor(Color(.label))
                        }
                        .tint(.secondary)
                    }
                    
                    Divider()
                        .padding(7)
                    
                    
                    HStack {
                        Text("Nutritions")
                            .font(.headline)
                            .foregroundColor(Color(.label))
                        Spacer()
                        
                        Text("100gr")
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.gray.opacity(0.2))
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                        
                    }
                    
                    Divider()
                        .padding(7)
                    
                    HStack {
                        Text("Reviews")
                            .font(.headline)
                            .foregroundStyle(Color(.label))
                        Spacer()
                        HStack(spacing: 4) {
                            ForEach(1...4, id: \.self) { _ in
                                Image(systemName: "star.fill")
                                    .foregroundStyle(.red)
                                    .font(.caption)
                            }
                        }
                        Image(systemName: "chevron.right")
                            .foregroundStyle(.secondary)
                        
                    }
                    
                    HStack {
                        Button {
                            //MARK: - TODO
                        } label: {
                            Text("Add  To Basket")
                                .frame(width: 300, height:25)
                                .font(.headline)
                                .foregroundStyle(Color(.systemBackground))
                                .padding()
                                .background(Color(.systemGreen))
                                .clipShape(.rect(cornerRadius: 20))
                        }
                       
                    }
                    .padding(.vertical,20)
                    
                }
                .padding()
    
                        
            Spacer()
        }
        .ignoresSafeArea()
        
    }
    
}

#Preview {
    ProductDetailView()
}
