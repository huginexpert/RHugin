\name{get.label}
\alias{get.label}

\title{Retrieve a Node Label}

\description{
Retrieve the human-readable label assigned to a node.
}

\usage{
get.label(domainOrClass, node)
}

\arguments{
  \item{domainOrClass}{an RHugin domain or class.}
  \item{node}{a character string specifying the name of a node in \code{domainOrClass}.}
}

\value{
A character string containing the label of \code{node}.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}: \code{h_node_get_label}.
}

\author{Hugin Expert \email{info@hugin.com}}

\examples{
# Create an RHugin domain
apple <- hugin.domain()

# Add nodes
add.node(apple, "Sick", states = c("yes", "no"))
add.node(apple, "Dry", states = c("yes", "no"))
add.node(apple, "Loses", states = c("yes", "no"))

# Set a label and retrieve it
set.label(apple, "Sick", "Is the Patient Sick?")
get.label(apple, "Sick")
}

\keyword{programming}
