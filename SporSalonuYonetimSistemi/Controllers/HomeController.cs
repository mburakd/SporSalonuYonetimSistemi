using Microsoft.AspNetCore.Mvc;

namespace SporSalonuYonetimSistemi.Controllers
{
    public class HomeController : Controller
    {
        public IActionResult Index()
        {
            return View();
        }
    }
}
