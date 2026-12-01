using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using FerreteriaValdivia.Data;
using FerreteriaValdivia.Models;

namespace FerreteriaValdivia.Controllers
{
    public class VentasController : Controller
    {
        private readonly AplicationDbContext _context;

        public VentasController(AplicationDbContext context)
        {
            _context = context;
        }

        // GET: Ventas
        public async Task<IActionResult> Index()
        {
            var ventas = await _context.Ventas
                .Include(v => v.Cliente)
                .Include(v => v.Empleado)
                .Include(v => v.Caja)
                .ToListAsync();
            return View(ventas);
        }

        // GET: Ventas/Crear
        public IActionResult Crear()
        {
            return View();
        }

        // POST: Ventas/Crear
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Crear(Venta venta)
        {
            // Fecha ya es DateTime y guarda fecha y hora juntas
            if (venta.Fecha == default)
            {
                venta.Fecha = DateTime.Now;
            }

            if (ModelState.IsValid)
            {
                _context.Add(venta);
                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }
            return View(venta);
        }

        // GET: Ventas/Editar/5
        public async Task<IActionResult> Editar(int? id)
        {
            if (id == null)
            {
                return NotFound();
            }

            var venta = await _context.Ventas.FindAsync(id);
            if (venta == null)
            {
                return NotFound();
            }
            return View(venta);
        }

        // POST: Ventas/Editar/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Editar(int id, Venta venta)
        {
            if (id != venta.id_Venta)
            {
                return NotFound();
            }

            if (ModelState.IsValid)
            {
                try
                {
                    _context.Update(venta);
                    await _context.SaveChangesAsync();
                }
                catch (DbUpdateConcurrencyException)
                {
                    if (!VentaExists(venta.id_Venta))
                    {
                        return NotFound();
                    }
                    else
                    {
                        throw;
                    }
                }
                return RedirectToAction(nameof(Index));
            }
            return View(venta);
        }

        // GET: Ventas/Eliminar/5
        public async Task<IActionResult> Eliminar(int? id)
        {
            if (id == null)
            {
                return NotFound();
            }

            var venta = await _context.Ventas
                .Include(v => v.Cliente)
                .Include(v => v.Empleado)
                .Include(v => v.Caja)
                .FirstOrDefaultAsync(m => m.id_Venta == id);

            if (venta == null)
            {
                return NotFound();
            }

            return View(venta);
        }

        // POST: Ventas/Eliminar/5
        [HttpPost, ActionName("Eliminar")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> EliminarConfirmed(int id)
        {
            var venta = await _context.Ventas.FindAsync(id);
            if (venta != null)
            {
                _context.Ventas.Remove(venta);
                await _context.SaveChangesAsync();
            }

            return RedirectToAction(nameof(Index));
        }

        // GET: Ventas/Reporte
        public async Task<IActionResult> Reporte()
        {
            var ventasConDetalles = await _context.Ventas
                .Include(v => v.Cliente)
                .Include(v => v.Empleado)
                .Include(v => v.Caja)
                .Select(v => new
                {
                    Venta = v,
                    TotalCalculado = _context.DetalleVentas
                        .Where(d => d.id_Venta == v.id_Venta)
                        .Sum(d => (decimal?)(d.Cantidad * d.PrecioUnitario)) ?? 0m
                })
                .ToListAsync();

            if (!ventasConDetalles.Any())
            {
                ViewBag.Mensaje = "No hay ventas registradas para generar analíticas.";
                return View(null);
            }

            // Obtiene la venta con el monto total calculado más alto
            var ventaTop = ventasConDetalles
                .OrderByDescending(x => x.TotalCalculado)
                .Select(x => x.Venta)
                .FirstOrDefault();

            // Estadísticas adicionales calculadas desde DetalleVenta
            ViewBag.TotalVentas = ventasConDetalles.Count;
            ViewBag.MontoTotalGeneral = ventasConDetalles.Sum(x => x.TotalCalculado);
            ViewBag.PromedioVentas = ventasConDetalles.Average(x => x.TotalCalculado);

            return View(ventaTop);
        }

        private bool VentaExists(int id)
        {
            return _context.Ventas.Any(e => e.id_Venta == id);
        }
    }
}