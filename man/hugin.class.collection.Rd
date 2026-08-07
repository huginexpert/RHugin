\name{hugin.class.collection}
\alias{hugin.class.collection}

\title{Create an RHugin Class Collection Object}

\description{
Create an RHugin class collection.  A class collection is a container for
one or more \dQuote{classes}, which are reusable templates of Bayesian
network fragments that can be instantiated within other classes or domains.
}

\usage{
hugin.class.collection()
}

\value{
An RHugin class collection.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_new_class_collection}.
}

\seealso{
\code{\link{hugin.class}} to create a class within a collection;
\code{\link{hugin.class.collection.parse}} to parse classes from a NET file or string.
}

\examples{
cc <- hugin.class.collection()
c1 <- hugin.class(cc, "myClass")
}

\keyword{programming}
