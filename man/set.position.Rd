\name{set.position}
\alias{set.position}

\title{Set the Position of a Node}

\description{
Set the display position (x- and y-coordinates) of a node within an RHugin
domain or class.  These parameters are used by applications that provide a graphical
representation of the network layout.
}

\usage{
set.position(domainOrClass, node, x, y)
}

\arguments{
  \item{domainOrClass}{an RHugin domain or class.}
  \item{node}{a character string specifying the name of the node whose
    position is to be set.}
  \item{x}{a numeric value specifying the x-coordinate of \code{node}.}
  \item{y}{a numeric value specifying the y-coordinate of \code{node}.}
}

\value{
A \code{NULL} value is returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_node_set_position}.
}

\note{
If the node is an output clone within an OOBN and the class is saved as a
NET file, the position will not be preserved because the NET file format does
not support positions for output clones.
}

\examples{
hd <- hugin.domain()
add.node(hd, "A", states = c("a1", "a2"))
add.node(hd, "B", states = c("b1", "b2"))

# Position nodes in the layout
set.position(hd, "A", 100, 200)
set.position(hd, "B", 400, 200)
}

\keyword{programming}
