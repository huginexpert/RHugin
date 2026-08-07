\name{set.class.size}
\alias{set.class.size}

\title{Set Node Size for a Class}

\description{
Set the width and height dimensions applied to all nodes of an OOBN class.
These parameters are used by the HUGIN GUI. 
}

\usage{
set.class.size(class, width, height)
}

\arguments{
  \item{class}{an RHugin class.}
  \item{width}{a numeric value specifying the width dimension for nodes in
    \code{class}.}
  \item{height}{a numeric value specifying the height dimension for nodes in
    \code{class}.}
}

\value{
A \code{NULL} value is invisibly returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_class_set_node_size}.
}

\seealso{
  \code{\link{set.domain.size}} to set node size for a domain;
  \code{\link{hugin.class}} to create a class.
}

\examples{
cc <- hugin.class.collection()
c1 <- hugin.class(cc, "myClass")
add.class.node(c1, "A", states = c("a1", "a2"))

# Set default node size for the class
set.class.size(c1, 60, 80)
}

\keyword{programming}
