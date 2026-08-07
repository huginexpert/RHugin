\name{hugin.domain.class}
\alias{hugin.domain.class}

\title{Create a Runtime Domain from a Class}

\description{
Create the runtime domain corresponding to an RHugin OOBN class.  The runtime
domain is a flat Bayesian network (a standard \code{RHuginDomain} object) that
can be compiled and used for inference.
}

\usage{
hugin.domain.class(class)
}

\arguments{
  \item{class}{an RHugin class.}
}

\details{
Creating a runtime domain is a recursive process.  First, domains corresponding
to instance nodes within \code{class} are constructed (by calling
\code{\link{hugin.domain.class}} recursively for each sub-class).  These
sub-domains are then merged into a common domain, and copies of all basic
(non-instance) nodes of \code{class} are added.  Finally, the formal input nodes
of the sub-domains are identified with their corresponding actual input nodes, if
any.

The resulting runtime domain contains only basic nodes --- instance nodes are
expanded away by the process.  Models and tables are copied from \code{class}; if
tables are up-to-date with respect to models in the class, they remain up-to-date
in the domain as well.

The domain is not compiled upon creation and must be explicitly compiled before
it can be used for inference via \code{\link{compile}}.
}

\value{
An RHugin domain containing the runtime expansion of \code{class}.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_class_create_domain}.
}

\seealso{
  \code{\link{compile}} to compile the resulting domain;
  \code{\link{propagate}} to perform inference on the compiled domain;
}

\examples{
cc <- hugin.class.collection()

# Create a simple class
c1 <- hugin.class(cc, "myClass")
add.class.node(c1, "A", states = c("a1", "a2"))
add.class.node(c1, "B", states = c("b1", "b2"))
add.edge(c1, "A", "B")

# Create the runtime domain from the class
domain <- hugin.domain.class(c1)

# Compile and propagate as usual with a standard domain
compile(domain)
propagate(domain)

# Query beliefs
get.belief(domain, "B")
}

\keyword{programming}
