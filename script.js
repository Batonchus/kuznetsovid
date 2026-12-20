const reg_login = document.querySelector('#reg_login')
const reg_password = document.querySelector('#reg_password')
const reg_fio = document.querySelector('#reg_fio')
const reg_phone = document.querySelector('#reg_phone')
const reg_email = document.querySelector('#reg_email')
const form = document.querySelector('.formly')

const reg_button = document.querySelector('.reg_button')

let user = {
    "Логин": reg_login.value,
    "Пароль": reg_password.value,
    "ФИО": reg_fio.value,
    "Телефон": reg_phone.value,
    "Почта": reg_email.value
}

const au_login = document.querySelector('#au_login')
const au_password = document.querySelector('#au_password')

const au_button = document.querySelector('.button_au')


form.addEventListener('submit', function(i){
    i.preventDefault()
    if (reg_login.value && reg_password.value && reg_fio.value && reg_phone.value && reg_email.value) {
        alert(`Вы успешно зарегистрировались, ${reg_fio.value}!`)
        let user = {
            "Логин": reg_login.value,
            "Пароль": reg_password.value,
            "ФИО": reg_fio.value,
            "Телефон": reg_phone.value,
            "Почта": reg_email.value
        }
        console.log(user)
    }
})
