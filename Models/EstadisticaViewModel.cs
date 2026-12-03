using System;
using System.Collections.Generic;

namespace FerreteriaValdivia.Models
{
    public class FrecuenciaCategoriaFila
    {
        public string Categoria { get; set; } = string.Empty;
        public int Fi { get; set; }
        public int FiAcumulada { get; set; }
        public decimal Hi { get; set; }
        public decimal Porcentaje { get; set; }
    }

    public class FrecuenciaPagoFila
    {
        public string MetodoPago { get; set; } = string.Empty;
        public int Fi { get; set; }
        public decimal Hi { get; set; }
        public decimal Porcentaje { get; set; }
        public decimal TotalBs { get; set; }
        public decimal PromedioBs { get; set; }
    }

    public class FrecuenciaUnidadesFila
    {
        public int Unidades { get; set; }
        public int Fi { get; set; }
        public decimal Porcentaje { get; set; }
    }

    public class PuntoGrafica
    {
        public string Etiqueta { get; set; } = string.Empty;
        public double Valor { get; set; }
        public bool Destacado { get; set; }
    }

    public class EstadisticaViewModel
    {
        // Totales reales
        public int TotalDetalles { get; set; }
        public int TotalVentas { get; set; }
        public int TotalPagos { get; set; }

        // Frecuencias reales
        public List<FrecuenciaCategoriaFila> FrecuenciasCategoria { get; set; } = new();
        public List<FrecuenciaPagoFila> FrecuenciasPago { get; set; } = new();
        public List<FrecuenciaUnidadesFila> FrecuenciasUnidades { get; set; } = new();

        // Descriptiva, posición y dispersión sobre montos reales (Cantidad * Precio_Unitario)
        public decimal RecaudacionTotal { get; set; }
        public decimal Media { get; set; }
        public decimal Mediana { get; set; }
        public decimal Moda { get; set; }
        public decimal Minimo { get; set; }
        public decimal Maximo { get; set; }
        public decimal Rango { get; set; }
        public decimal Q1 { get; set; }
        public decimal Q2 { get; set; }
        public decimal Q3 { get; set; }
        public decimal Ric { get; set; }
        public decimal VarianzaMuestral { get; set; }
        public decimal DesviacionEstandar { get; set; }
        public decimal CoeficienteVariacion { get; set; }

        // Probabilidad condicional y unión (datos reales)
        public string CategoriaEventoA { get; set; } = string.Empty;
        public string MetodoEventoB { get; set; } = string.Empty;
        public decimal UmbralMontoC { get; set; } = 250m;
        public decimal ProbA { get; set; }
        public decimal ProbB { get; set; }
        public decimal ProbC { get; set; }
        public decimal ProbCondicionalCDadaA { get; set; }
        public decimal ProbUnionAB { get; set; }
        public decimal ProbInterseccionAB { get; set; }
        public decimal ProdProbAyB { get; set; }

        // Poisson (demanda por hora real)
        public double LambdaPoisson { get; set; }
        public int KPoisson { get; set; } = 4;
        public int KMinPoisson { get; set; } = 6;
        public double ProbPoissonExactaK { get; set; }
        public double ProbPoissonMayorIgualKMin { get; set; }
        public List<PuntoGrafica> SeriePoisson { get; set; } = new();

        // Normal (recaudación diaria real)
        public int DiasConRecaudacion { get; set; }
        public double MuNormal { get; set; }
        public double SigmaNormal { get; set; }
        public double ValorYSuperior { get; set; } = 5200;
        public double ValorYInferior { get; set; } = 3500;
        public double ZSuperior { get; set; }
        public double ZInferior { get; set; }
        public double ProbNormalMayorYSup { get; set; }
        public double ProbNormalMenorYInf { get; set; }
        public double Percentil90Normal { get; set; }
        public List<PuntoGrafica> CurvaNormal { get; set; } = new();
    }
}