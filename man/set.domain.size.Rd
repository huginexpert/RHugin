\name{set.domain.size}
\alias{set.domain.size}

\title{Set Node Size for a Domain}

\description{
Set the width and height dimensions applied to all nodes of an RHugin domain.
These parameters are used by applications that display the layout of the
network in a graphical manner.
}

\usage{
set.domain.size(domain, width, height)
}

\arguments{
  \item{domain}{an RHugin domain.}
  \item{width}{a numeric value specifying the width dimension for nodes in
    \code{domain}.}
  \item{height}{a numeric value specifying the height dimension for nodes in
    \code{domain}.}
}

\value{
A \code{NULL} value is invisibly returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_domain_set_node_size}.
}

\seealso{
  \code{\link{set.class.size}} to set node size for an OOBN class.
}

\examples{
hd <- hugin.domain()
add.node(hd, "A", states = c("a1", "a2"))
add.node(hd, "B", states = c("b1", "b2"))
add.edge(hd, "A", "B")

# Set default node size for the domain
set.domain.size(hd, 50, 75)
}

\keyword{programming}
