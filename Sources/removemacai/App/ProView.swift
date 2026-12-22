import SwiftUI

struct ProView: View {
  @Environment(AppModel.self) private var model
  @LocalState private var state = Pro.State()
  @LocalState private var busy = false
  @LocalState private var problem: String?

  var body: some View {
    Form {
      Section {
        Text("Pro keeps your Mac the way you set it up. After a macOS update it puts back the settings the update reset, and every Sunday it moves files that rebuild themselves to the Trash.")
          .foregroundStyle(.secondary)
          .fixedSize(horizontal: false, vertical: true)
        Text("Pro is unlocked in this build. No license key or subscription is needed.")
          .foregroundStyle(.secondary)
          .fixedSize(horizontal: false, vertical: true)
      }
      Section("Keep It That Way") {
        Toggle("Put settings back after macOS updates", isOn: Binding(
          get: { state.watch },
          set: { on in change { Pro.setWatch(on) } }))
          .disabled(busy)
        Toggle("Clean up every Sunday", isOn: Binding(
          get: { !state.weeklyClean.isEmpty },
          set: { on in change { Pro.setWeeklyClean(on ? Pro.cleanable : []) } }))
          .disabled(busy)
        Text("The clean-up moves Xcode build data and device support, iPhone and iPad updates, and old macOS installers to the Trash. It never asks for your password.")
          .font(.caption).foregroundStyle(.secondary)
          .fixedSize(horizontal: false, vertical: true)
      }
      if let problem {
        Section { Text(problem).foregroundStyle(AppStyle.warning).textSelection(.enabled) }
      }
    }
    .pageForm("RemoveMacAI Pro")
    .task(id: model.proState) { state = model.proState }
  }

  func change(_ body: @escaping @Sendable () -> String?) {
    guard !SampleMode.active else { return }
    busy = true
    Task.detached {
      let error = body()
      await MainActor.run {
        busy = false
        problem = error.map(localizedMessage)
        state = Pro.load()
        model.cachedPro = state
      }
    }
  }
}
