\name{compute_oxygen_delivery}
\alias{compute_oxygen_delivery}
\title{Oxygen delivery in blood}
\description{Calculates systemic oxygen delivery (DO2) from cardiac output and total blood oxygen content.}
\arguments{
\item{co}{A numeric value. Cardiac output (L/min). Defaults to 5.}

\item{total.oxygen}{A numeric value. Total oxygen content in blood (mL O2 / dL blood, i.e., mL O2 / 100 mL blood).}

}
\usage{
compute_oxygen_delivery(co = 5, total.oxygen)
}
\details{Calculates oxygen delivery as \code{DO2 = co * total.oxygen * 10}, where the factor of 10 converts deciliters to liters (10 dL/L) so that cardiac output in L/min and oxygen content in mL O2 / dL yield oxygen delivery in mL O2 / min.}
\value{
A numeric value representing oxygen delivery (DO2) in mL O2 / min.
}
\examples{
compute_oxygen_delivery(co = 5, total.oxygen = 20)
}
