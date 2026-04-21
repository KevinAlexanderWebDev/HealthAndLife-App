using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using FluentValidation;
using HealthandLife_App.Models;

namespace HealthandLife_App.Validators
{
    public class UserValidator : AbstractValidator<User>
    {
        public UserValidator()
        {
            RuleFor(x => x.Name).NotEmpty().WithMessage("El nombre es requerido.");
            RuleFor(x => x.UserName).NotEmpty().WithMessage("El nombre de usuario es requerido.");
            RuleFor(x => x.Email).NotEmpty().WithMessage("El Email es requerido.").EmailAddress().WithMessage("Introduce un email válido.");
            RuleFor(x => x.Password).NotEmpty().WithMessage("La contraseña es requerida.")
                                    .MinimumLength(6).WithMessage("La contraseña debe tener mínimo 6 caracteres.");
        }

        public Func<object, string, Task<IEnumerable<string>>> ValidateValue => async (model, propertyName) =>
        {
            var result = await ValidateAsync(ValidationContext<User>.CreateWithOptions((User)model, x => x.IncludeProperties(propertyName)));
            if (result.IsValid)
                return Array.Empty<string>();
            return result.Errors.Select(e => e.ErrorMessage);
        };
    }
}
