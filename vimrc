" Ваши базовые настройки
set title
set number
set expandtab
set hlsearch
set ignorecase
set smartcase
set exrc
set tabstop=4
set shiftwidth=4
set softtabstop=4
set termguicolors
colorscheme catppuccin_macchiato
syntax on
filetype plugin indent on
" === Настройки для C++ ===

" Автоотступы
set autoindent
set smartindent
set cindent

" Показывать парные скобки
set showmatch
set matchtime=2

" Относительная нумерация строк (удобно для навигации)
set relativenumber

" Показывать текущую позицию курсора
set ruler
set cursorline

" Включить мышь
set mouse=a

" Подсветка синтаксиса для C++17/20
let g:cpp_class_scope_highlight = 1
let g:cpp_member_variable_highlight = 1
let g:cpp_class_decl_highlight = 1
let g:cpp_posix_standard = 1
let g:cpp_experimental_template_highlight = 1

" Автодополнение скобок, кавычек
inoremap ( ()<Left>
inoremap [ []<Left>
inoremap { {}<Left>
inoremap " ""<Left>
inoremap ' ''<Left>

" Подсветка строк длиннее 80 символов
highlight OverLength ctermbg=red ctermfg=white guibg=#592929
match OverLength /\%81v.\+/

" Определить C++ файлы
autocmd BufRead,BufNewFile *.cpp,*.hpp set filetype=cpp

" Подсветка SFML
autocmd FileType cpp syntax keyword cppType RenderWindow VideoMode Event Sprite Texture Vector2f Vector2i Vector2u Color
autocmd FileType cpp syntax keyword cppType FloatRect IntRect Clock Time Font Text
autocmd FileType cpp syntax keyword cppType CircleShape RectangleShape ConvexShape
autocmd FileType cpp syntax keyword cppType Keyboard Mouse Joystick
autocmd FileType cpp syntax keyword cppType Sound SoundBuffer Music
autocmd FileType cpp syntax keyword cppType View Image
autocmd FileType cpp syntax keyword cppConstant sf

" Расширенная подсветка SFML
autocmd FileType cpp syntax keyword cppType RenderWindow VideoMode Event Sprite Texture
autocmd FileType cpp syntax keyword cppType Vector2f Vector2i Vector2u Vector3f
autocmd FileType cpp syntax keyword cppType Color FloatRect IntRect
autocmd FileType cpp syntax keyword cppType Clock Time Font Text
autocmd FileType cpp syntax keyword cppType CircleShape RectangleShape ConvexShape Shape
autocmd FileType cpp syntax keyword cppType Keyboard Mouse Joystick Touch Sensor
autocmd FileType cpp syntax keyword cppType Sound SoundBuffer Music
autocmd FileType cpp syntax keyword cppType View Image RenderTexture
autocmd FileType cpp syntax keyword cppType Transformable Drawable
autocmd FileType cpp syntax keyword cppType VertexArray Vertex PrimitiveType
autocmd FileType cpp syntax keyword cppType Shader RenderStates BlendMode

" Подсветка методов и свойств SFML
autocmd FileType cpp syntax keyword cppStatement isOpen pollEvent close clear draw display
autocmd FileType cpp syntax keyword cppStatement setFillColor setPosition setRadius setSize
autocmd FileType cpp syntax keyword cppStatement loadFromFile getGlobalBounds getLocalBounds
autocmd FileType cpp syntax keyword cppStatement setTexture setFont setString setCharacterSize
autocmd FileType cpp syntax keyword cppStatement play pause stop setVolume setLoop

" Подсветка namespace sf
autocmd FileType cpp syntax match cppNamespace /\<sf\>\(::\)\@=/

" Подсветка enum значений
autocmd FileType cpp syntax keyword cppConstant Closed Resized LostFocus GainedFocus
autocmd FileType cpp syntax keyword cppConstant TextEntered KeyPressed KeyReleased
autocmd FileType cpp syntax keyword cppConstant MouseMoved MouseButtonPressed MouseButtonReleased
autocmd FileType cpp syntax keyword cppConstant Red Green Blue Yellow Magenta Cyan White Black
