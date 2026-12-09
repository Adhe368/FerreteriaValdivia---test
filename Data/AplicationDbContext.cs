using Microsoft.EntityFrameworkCore;
using FerreteriaValdivia.Models;

namespace FerreteriaValdivia.Data
{
    public class AplicationDbContext : DbContext
    {
        public AplicationDbContext(DbContextOptions<AplicationDbContext> options) : base(options) { }

        public DbSet<Rol> Roles { get; set; }
        public DbSet<Categoria> Categorias { get; set; }
        public DbSet<Proveedor> Proveedores { get; set; }
        public DbSet<Cliente> Clientes { get; set; }
        public DbSet<Empleado> Empleados { get; set; }
        public DbSet<Caja> Cajas { get; set; }
        public DbSet<Producto> Productos { get; set; }
        public DbSet<Venta> Ventas { get; set; }
        public DbSet<DetalleVenta> DetalleVentas { get; set; }
        public DbSet<Pago> Pagos { get; set; }
        public DbSet<Usuario> Usuarios { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            modelBuilder.Entity<Rol>(entity =>
            {
                entity.ToTable("rol");
                entity.Ignore(r => r.Usuarios);
            });

            modelBuilder.Entity<Categoria>().ToTable("categoria");
            modelBuilder.Entity<Proveedor>().ToTable("proveedor");
            modelBuilder.Entity<Cliente>().ToTable("cliente");
            modelBuilder.Entity<Empleado>().ToTable("empleado");
            modelBuilder.Entity<Caja>().ToTable("caja");
            modelBuilder.Entity<Venta>().ToTable("venta");
            modelBuilder.Entity<DetalleVenta>().ToTable("detalleventa");
            modelBuilder.Entity<Pago>().ToTable("pago");

            modelBuilder.Entity<Usuario>(entity =>
            {
                entity.ToTable("usuarios");
                entity.Ignore(u => u.Empleado);
                entity.Ignore("RolId_Rol");
                entity.Ignore("Rol_Id");
            });

            modelBuilder.Entity<Producto>(entity =>
            {
                entity.ToTable("productos");
                entity.HasKey(e => e.CodigoProducto);
                entity.Property(e => e.CodigoProducto).HasColumnName("CodigoProducto");
                entity.Property(e => e.Nombre).HasColumnName("Nombre_Producto");
                entity.Property(e => e.PrecioVenta).HasColumnName("PrecioVenta");
                entity.Property(e => e.StockMinimo).HasColumnName("StockMinimo");
                entity.Property(e => e.StockActual).HasColumnName("StockActual");
                entity.Property(e => e.IdCategoria).HasColumnName("id_Categoria");
                entity.Property(e => e.IdProveedor).HasColumnName("id_Proveedor");
            });
        }
    }
}