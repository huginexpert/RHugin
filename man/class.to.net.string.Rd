\name{class.to.net.string}
\alias{class.to.net.string}

\title{Convert a Class to NET String Representation}

\description{
Create a string containing a NET specification of an RHugin OOBN class.  This
string can be parsed directly by
\code{\link{hugin.class.collection.parse}} to reconstruct the network.
}

\usage{
class.to.net.string(class)
}

\arguments{
  \item{class}{an RHugin class.}
}

\value{
A character string containing the NET representation of \code{class}.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_class_to_net_string}.
}

\seealso{
  \code{\link{hugin.class.collection.parse}} to parse a NET string and
    reconstruct a class collection;
  \code{\link{hugin.class}} to create a class.
}

\examples{
cc <- hugin.class.collection()
c1 <- hugin.class(cc, "myClass")
add.class.node(c1, "A", states = c("a1", "a2"))
set.table(c1, "A", c(0.3, 0.7))

# Export to NET string
net_str <- class.to.net.string(c1)
cat(net_str, "\n")
}

\keyword{programming}
