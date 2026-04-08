using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using HealthandLife_App.Models;

namespace HealthandLife_App.Services {
    public class AuthService {
        public User CurrentUser { get; private set; }
        public bool IsAutheticated => CurrentUser != null;

        public void Login(User user) => CurrentUser = user;
        public void Logout() => CurrentUser = null;
    }
}
