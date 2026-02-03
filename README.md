# IMT-FIL-A2-pokedex

Developed as a lab assignment for IMT Atlantique, this Flutter Pokedex utilizes
the [PokebuildAPI](https://pokebuildapi.fr/api/v1) with a focus on optimized data handling,
type-safe JSON sanitization, and dynamic UI.

| Home List Screen                                                          | Search Screen                                                                             |
|---------------------------------------------------------------------------|-------------------------------------------------------------------------------------------|
| ![IMT-FIL-A2-pokedex-list.webp](screenshots/IMT-FIL-A2-pokedex-list.webp) | ![IMT-FIL-A2-pokedex-draco_search.webp](screenshots/IMT-FIL-A2-pokedex-draco_search.webp) |

### Architecture & Data

* **Service Layer:** Centralized `PokemonService` using the `http` package with shared private
  helpers to minimize code duplication during API calls.
* **Robust Parsing:** Employs `json_serializable` with custom logic to sanitize API inconsistencies.
* **State Management:** Implements a "Master/Filtered" list pattern in the UI to allow instantaneous
  local searching/filtering without repeated network requests.

| Type Filters Screen                                                                       | Type Filters Results Screen                                                                             |
|-------------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------------------|
| ![IMT-FIL-A2-pokedex-type_filters.webp](screenshots/IMT-FIL-A2-pokedex-type_filters.webp) | ![IMT-FIL-A2-pokedex-type_filter_results.webp](screenshots/IMT-FIL-A2-pokedex-type_filter_results.webp) |

| Gen Filters Screen                                                                      | Gen Filters Results Screen                                                                            |
|-----------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------------|
| ![IMT-FIL-A2-pokedex-gen_filters.webp](screenshots/IMT-FIL-A2-pokedex-gen_filters.webp) | ![IMT-FIL-A2-pokedex-gen_filter_results.webp](screenshots/IMT-FIL-A2-pokedex-gen_filter_results.webp) |

### Key Features

* **"Who's That Pokémon?" Game:** Uses `ColorFiltered` with `BlendMode.srcIn` to programmatically
  generate silhouettes from standard sprites; includes a state-driven score/life system.

| Guess Game Screen                                                           | Guess Game Win Screen                                                               | Guess Game Fail Screen                                                                |
|-----------------------------------------------------------------------------|-------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------|
| ![IMT-FIL-A2-pokedex-guess.webp](screenshots/IMT-FIL-A2-pokedex-guess.webp) | ![IMT-FIL-A2-pokedex-guess_win.webp](screenshots/IMT-FIL-A2-pokedex-guess_win.webp) | ![IMT-FIL-A2-pokedex-guess_fail.webp](screenshots/IMT-FIL-A2-pokedex-guess_fail.webp) |

* **Dynamic UI:** Background gradients are computed at runtime based on the Pokémon’s specific
  types (Primary/Secondary).

| Details Screen                                                                                      | Details Screen                                                                                  | Details Screen                                                                                |
|-----------------------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------|
| ![IMT-FIL-A2-pokedex-dracaufeu_details.webp](screenshots/IMT-FIL-A2-pokedex-dracaufeu_details.webp) | ![IMT-FIL-A2-pokedex-melofee_details.webp](screenshots/IMT-FIL-A2-pokedex-melofee_details.webp) | ![IMT-FIL-A2-pokedex-mewtwo_details.webp](screenshots/IMT-FIL-A2-pokedex-mewtwo_details.webp) |

* **Optimized Performance:** Uses `cached_network_image` for persistence and `Hero` widgets for
  seamless transitions between the grid and detail views.
* **Deep Navigation:** Supports recursive evolution traversal by fetching full Pokémon data-objects
  from simple references (`PokemonRef`).