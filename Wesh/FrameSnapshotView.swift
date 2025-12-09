//
//  FrameSnapshotView.swift
//  Wesh
//
//  Created by natalee chen on 01/12/2025.
//
import SwiftUI
import SwiftDate
import _PhotosUI_SwiftUI


struct FrameSnapshotView: View {
    @State private var showPicker = false
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var selectedUIImage: UIImage?
    @Binding var bottle: Bottle
    

    var body: some View {
        VStack(spacing: 14) {

            //Select photo from the album
            ZStack {
                if let data = bottle.photoData,
                   let uiImage = UIImage(data: data) {

                    // User photo
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .clipped()
                } else {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(red: 0.95, green: 0.97, blue: 1.0))
                        .overlay {
                            VStack {
                                Image(systemName: "photo")
                                    .font(.system(size: 46))
                                    .foregroundStyle(.gray.opacity(0.5))
                                Text("Tap to add a photo")
                                    .font(.caption)
                                    .foregroundStyle(.gray.opacity(0.7))
                            }
                        }
                }
            }
            .aspectRatio(3/2, contentMode: .fit)
            // Photo picker
            PhotosPicker(selection: $selectedPhoto, matching: .images) {
                ZStack {
                    if let data = bottle.photoData,
                       let uiImage = UIImage(data: data) {

                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .clipShape(RoundedRectangle(cornerRadius: 12))

                    } else {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(red: 0.95, green: 0.97, blue: 1.0))
                            .overlay {
                                VStack {
                                    Image(systemName: "photo")
                                        .font(.system(size: 46))
                                        .foregroundStyle(.gray.opacity(0.5))
                                    Text("Tap to add a photo")
                                        .font(.caption)
                                        .foregroundStyle(.gray.opacity(0.7))
                                }
                            }
                    }
                }
                .aspectRatio(3/2, contentMode: .fit)
            }
            .onChange(of: selectedPhoto) { newItem in
                Task {
                    if let data = try? await newItem?.loadTransferable(type: Data.self),
                       let image = UIImage(data: data) {
                        bottle.photoData = image.jpegData(compressionQuality: 0.9)
                    }
                }
            }


            Text("“\(bottle.reward.isEmpty ? "Our memory💭✨" : bottle.reward)”")
                .font(.headline)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 4)

            // Frame watermark
            Text("\(bottle.userA) • \(bottle.userB)")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if let endDate = bottle.endDate {
                VStack(spacing: 2) {
                    Text(endDate.formatted(date: .numeric, time: .omitted)) //omitted = abbreviated
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Group {
                        let end = DateInRegion(endDate, region: .current)
                        let now = DateInRegion(Date(), region: .current)
                        Text("Reached \(end.toRelative(since: now))") //eg: Reached 2 hours ago
                    }
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(.white)
        )
    }
}
