\name{set.label}
\alias{set.label}

\title{Set a Node Label}

\description{
Set the human-readable label of a node.  The label is displayed by Hugin's graphical tools and can contain multi-line text using newline characters.
}

\usage{
set.label(domainOrClass, node, label)
}

\arguments{
  \item{domainOrClass}{an RHugin domain or class.}
  \item{node}{a character string specifying the name of a node in \code{domainOrClass}.}
  \item{label}{a character string giving the label to assign to \code{node}.}
}

\value{
a \code{NULL} value is invisibly returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}: \code{h_node_set_label}.
}

\author{Hugin Expert \email{info@hugin.com}}

\examples{
# Create an RHugin domain
apple <- hugin.domain()

# Add nodes
add.node(apple, "Sick", states = c("yes", "no"))
add.node(apple, "Dry", states = c("yes", "no"))
add.node(apple, "Loses", states = c("yes", "no"))

# Set labels (can include newlines for multi-line display)
set.label(apple, "Sick", "Is the Patient Sick?")
set.label(apple, "Dry", "Dry Cough\nPresent?")
}

\keyword{programming}
