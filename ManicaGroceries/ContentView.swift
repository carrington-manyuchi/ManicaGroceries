//
//  ContentView.swift
//  ManicaGroceries
//
//  Created by Manyuchi, Carrington C on 2025/08/16.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        NavigationStack {
            VStack {
                Image("banner_top")
                    .resizable()
                    .scaledToFit()
                
                HStack(alignment: .lastTextBaseline) {
                    Text("Exclusive Offer")
                        .font(.title)
                        .fontWeight(.regular)
                    Spacer()
                    Button {} label: {
                        Text("See all")
                    }
                }
                .padding(.vertical)
                
                ScrollView(.horizontal) {
                    HStack(spacing: 20) {
                    ForEach(1...6, id: \.self) { _ in
                            VStack {
                                Image("banana")
                                    .resizable()
                                    .frame(width: 120, height: 100)
                                    .scaledToFill()
                                
                                VStack(alignment: .leading) {
                                    Text("Organic Bananas")
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                    Text("7pcs, Priceg")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                    HStack {
                                        Text("$4.99")
                                            .font(.body)
                                        Spacer()
                                        Image(systemName: "plus")
                                            .font(.title)
                                            .fontWeight(.semibold)
                                            .foregroundStyle(.white)
                                            .padding(8)
                                            .background(.green)
                                            .clipShape(RoundedRectangle(cornerRadius: 10))
                                    }
                                }
                            }
                            .padding()
                            .background {
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(.secondary, style: StrokeStyle(lineWidth: 1, dash: [1, 1]))
                            }
                        }
                    }
                }
                .scrollIndicators(.hidden)
                
                HStack(alignment: .lastTextBaseline) {
                    Text("Best Selling")
                        .font(.title)
                        .fontWeight(.regular)
                    Spacer()
                    Button {
                        
                    } label: {
                        Text("See all")
                    }
                }
                .padding(.vertical)
                
                ScrollView(.horizontal) {
                    HStack(spacing: 20) {
                        ForEach(1...8, id: \.self) { _ in
                            VStack {
                                Image("bell_pepper_red")
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 100, height: 100)
                                VStack(alignment: .leading, spacing: 5) {
                                    Text("Bell Pepper Red")
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                    Text("1kg, Priceg")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                    
                                    HStack(spacing: 20) {
                                        Text("$12.99")
                                            .font(.body)
                                        
                                        Image(systemName: "plus")
                                            .font(.title)
                                            .fontWeight(.semibold)
                                            .foregroundStyle(.white)
                                            .padding(8)
                                            .background(.green)
                                            .clipShape(RoundedRectangle(cornerRadius: 10))
                                    }
                                }
                            }
                            .padding()
                            .background {
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(.secondary, style: StrokeStyle(lineWidth: 1, dash: [1, 1]))
                            }
                        }
                    }
                }
                .scrollIndicators(.hidden)
                
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
